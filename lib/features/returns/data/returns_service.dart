import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../ledger/models/documents.dart';
import '../../ledger/models/exceptions.dart';
import '../../master/models/partner.dart';
import '../../sales/domain/basket.dart';
import '../../sales/domain/receipt_number.dart';
import '../../sales/domain/tax_engine.dart';
import '../../session/models/remote_config.dart';
import '../../settlement/data/day_state.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';

/// One line of a return: what comes back, why, and the evidence.
class ReturnDraftLine {
  const ReturnDraftLine({required this.line, required this.reason, this.invoiceId, this.expiryDate, this.photoPath});

  /// Product, UoM, quantity, unit price and taxes (the same model as the sales basket).
  final BasketLine line;
  final ReturnReason reason;
  final int? invoiceId;

  /// `YYYY-MM-DD`.
  final String? expiryDate;
  final String? photoPath;

  ReturnDraftLine copyWith({BasketLine? line, ReturnReason? reason, int? invoiceId, String? expiryDate, String? photoPath, bool clearPhoto = false}) =>
      ReturnDraftLine(
        line: line ?? this.line,
        reason: reason ?? this.reason,
        invoiceId: invoiceId ?? this.invoiceId,
        expiryDate: expiryDate ?? this.expiryDate,
        photoPath: clearPhoto ? null : (photoPath ?? this.photoPath),
      );

  /// True when a photo is mandatory for this line (reason says so, or damaged goods with `return_requires_photo_for_damage`).
  bool photoRequired(FeaturesConfig features) => reason.requiresPhoto || (reason.condition == 'damaged' && features.returnRequiresPhotoForDamage);
}

class ReturnRequest {
  const ReturnRequest({
    required this.partner,
    this.visitUuid,
    required this.lines,
    this.settle = 'credit_note',
    this.refundMode,
    this.note = '',
    this.lat,
    this.lng,
  });

  final Partner partner;
  final String? visitUuid;
  final List<ReturnDraftLine> lines;

  /// `credit_note` or `cash_refund`.
  final String settle;
  final PaymentMode? refundMode;
  final String note;
  final double? lat;
  final double? lng;
}

/// Creates returns (`return` operation): resellable goods go back to the van stock at once (locally), damaged and expired
/// goods do not (the server puts them in quarantine).
class ReturnsService {
  ReturnsService({
    required this.db,
    required this.outbox,
    required this.ledger,
    required this.dayState,
    required this.config,
    required this.devicePrefix,
    DateTime Function()? clock,
    Uuid? uuid,
  })  : _clock = clock ?? DateTime.now,
        _uuid = uuid ?? const Uuid();

  final AppDatabase db;
  final OutboxRepository outbox;
  final LedgerRepository ledger;
  final DayStateRepository dayState;
  final RemoteConfig Function() config;
  final String Function() devicePrefix;
  final DateTime Function() _clock;
  final Uuid _uuid;

  Future<ReturnBundle> create(ReturnRequest r) async {
    final cfg = config();
    final decimals = cfg.currency.decimals;
    final now = _clock();
    if (r.lines.isEmpty) throw const ValidationException('empty_basket');
    if (!cfg.features.allowReturns) throw const ValidationException('returns_disabled');
    if ((await dayState.lockFor(dateKey(now))).locked) throw const DayClosedException();
    if (r.settle == 'cash_refund' && r.refundMode == null) throw const ValidationException('refund_mode');
    for (final l in r.lines) {
      if (l.line.qty <= 0) throw const ValidationException('quantity');
      if (l.photoRequired(cfg.features) && (l.photoPath == null || l.photoPath!.isEmpty)) throw const ValidationException('photo');
    }
    final amounts = r.lines.map((l) => l.line.amounts(decimals)).toList();
    final totals = TaxEngine.sum(amounts);
    final effects = await ledger.effectsFor(r.partner.id);
    final retUuid = _uuid.v4();

    return db.transaction(() async {
      final seq = await outbox.reserveSeq();
      final receiptNo = ReceiptNumber.format(devicePrefix(), seq);
      final balanceAfter = roundHalfUp(
          r.partner.credit.balance + effects.balanceDelta - (r.settle == 'credit_note' ? totals.total : 0), decimals);
      final op = await outbox.enqueue(
        type: OpType.returnGoods,
        partnerId: r.partner.id,
        refUuid: retUuid,
        deviceTime: now,
        localSeq: seq,
        payload: {
          'return_uuid': retUuid,
          if (r.visitUuid != null) 'visit_uuid': r.visitUuid,
          'partner_id': r.partner.id,
          'receipt_no': receiptNo,
          'lines': [
            for (final l in r.lines)
              {
                'product_id': l.line.productId,
                'uom_id': l.line.uom.id,
                'qty': l.line.qty,
                'unit_price': l.line.unitPrice,
                'tax_ids': l.line.taxIds,
                'reason_id': l.reason.id,
                if (l.invoiceId != null) 'invoice_id': l.invoiceId,
                if (l.expiryDate != null && l.expiryDate!.isNotEmpty) 'expiry_date': l.expiryDate,
                if (l.photoPath != null) 'photo_file': l.photoPath,
              }
          ],
          'settle': r.settle,
          if (r.settle == 'cash_refund') 'refund_mode_id': r.refundMode!.id,
          if (r.note.isNotEmpty) 'note': r.note,
          if (r.lat != null) 'lat': r.lat,
          if (r.lng != null) 'lng': r.lng,
        },
      );
      await db.into(db.returns).insert(ReturnsCompanion.insert(
            uuid: retUuid,
            opUuid: op.uuid,
            localSeq: seq,
            receiptNo: receiptNo,
            partnerId: r.partner.id,
            customerName: Value(r.partner.name),
            customerCode: Value(r.partner.ref),
            customerAddress: Value(r.partner.address),
            customerVat: Value(r.partner.vat),
            visitUuid: Value(r.visitUuid),
            businessDate: dateKey(now),
            createdAt: now,
            settle: Value(r.settle),
            refundModeId: Value(r.refundMode?.id),
            untaxed: Value(totals.untaxed),
            tax: Value(totals.tax),
            total: Value(totals.total),
            balanceAfter: Value(balanceAfter),
            note: Value(r.note),
            latitude: Value(r.lat),
            longitude: Value(r.lng),
          ));
      for (var i = 0; i < r.lines.length; i++) {
        final l = r.lines[i];
        final a = amounts[i];
        await db.into(db.returnLines).insert(ReturnLinesCompanion.insert(
              returnUuid: retUuid,
              position: Value(i),
              productId: l.line.productId,
              name: Value(l.line.name),
              code: Value(l.line.code),
              uomId: l.line.uom.id,
              uomName: Value(l.line.uom.name),
              factor: Value(l.line.uom.factor),
              qty: l.line.qty,
              qtyBase: roundHalfUp(l.line.qtyBase, 6),
              unitPrice: l.line.unitPrice,
              taxIds: Value(jsonEncode(l.line.taxIds)),
              taxPct: Value(l.line.taxPct),
              untaxed: Value(a.untaxed),
              tax: Value(a.tax),
              total: Value(a.total),
              reasonId: l.reason.id,
              reasonName: Value(l.reason.name),
              condition: Value(l.reason.condition),
              invoiceId: Value(l.invoiceId),
              expiryDate: Value(l.expiryDate),
              photoPath: Value(l.photoPath),
            ));
      }
      return (await ledger.getReturn(retUuid))!;
    });
  }
}
