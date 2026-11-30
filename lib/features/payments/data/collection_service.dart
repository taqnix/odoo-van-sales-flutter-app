import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../ledger/models/exceptions.dart';
import '../../master/models/partner.dart';
import '../../sales/domain/receipt_number.dart';
import '../../session/models/remote_config.dart';
import '../../settlement/data/day_state.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';
import '../domain/allocation.dart';

class CollectionRequest {
  const CollectionRequest({
    required this.partner,
    this.visitUuid,
    required this.mode,
    required this.amount,
    this.reference = '',
    this.checkNo = '',
    this.bank = '',
    this.checkDate = '',
    this.photoPath,
    this.chosen,
    this.lat,
    this.lng,
  });

  final Partner partner;
  final String? visitUuid;
  final PaymentMode mode;
  final double amount;
  final String reference;
  final String checkNo;
  final String bank;
  final String checkDate;
  final String? photoPath;

  /// Invoices picked by hand (invoice id to amount). Null: allocate automatically, oldest first.
  final Map<int, double>? chosen;
  final double? lat;
  final double? lng;
}

/// Creates collections (`payment` operation) against a customer's open invoices.
class CollectionService {
  CollectionService({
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

  /// The open invoices with what is still due after the not yet synced local collections.
  Future<List<OpenInvoice>> openInvoices(Partner partner) async {
    final pending = await ledger.pendingAllocations(partner.id);
    final out = <OpenInvoice>[];
    for (final i in partner.openInvoices) {
      final residual = roundHalfUp(i.residual - (pending[i.id] ?? 0), 2);
      if (residual > 0.0049) out.add(i.toOpenInvoice(residual: residual));
    }
    return out;
  }

  /// Preview of the allocation (oldest first or the chosen invoices).
  Future<AllocationResult> preview(Partner partner, double amount, {Map<int, double>? chosen}) async {
    final invoices = await openInvoices(partner);
    return chosen == null
        ? PaymentAllocator.oldestFirst(invoices: invoices, amount: amount)
        : PaymentAllocator.chosen(invoices: invoices, amounts: chosen, paymentAmount: amount);
  }

  Future<CollectionRow> create(CollectionRequest r) async {
    final cfg = config();
    final decimals = cfg.currency.decimals;
    final now = _clock();
    if (r.amount <= 0) throw const ValidationException('payment_amount');
    if ((await dayState.lockFor(dateKey(now))).locked) throw const DayClosedException();
    if (r.mode.requiresReference && r.reference.trim().isEmpty && !r.mode.isPdc) throw const ValidationException('reference');
    if (r.mode.isPdc && (r.checkNo.trim().isEmpty || r.checkDate.trim().isEmpty)) throw const ValidationException('pdc_details');
    if (r.mode.requiresPhoto && (r.photoPath == null || r.photoPath!.isEmpty)) throw const ValidationException('photo');
    final alloc = await preview(r.partner, r.amount, chosen: r.chosen);
    final effects = await ledger.effectsFor(r.partner.id);
    final colUuid = _uuid.v4();
    final invoiceNames = {for (final i in r.partner.openInvoices) i.id: i.name};

    return db.transaction(() async {
      final seq = await outbox.reserveSeq();
      final receiptNo = ReceiptNumber.format(devicePrefix(), seq);
      // A PDC does not reduce the balance; cash and digital do.
      final balanceAfter = roundHalfUp(r.partner.credit.balance + effects.balanceDelta - (r.mode.isPdc ? 0 : r.amount), decimals);
      final op = await outbox.enqueue(
        type: OpType.payment,
        partnerId: r.partner.id,
        refUuid: colUuid,
        deviceTime: now,
        localSeq: seq,
        payload: {
          'payment_uuid': colUuid,
          'partner_id': r.partner.id,
          'mode_id': r.mode.id,
          'amount': roundHalfUp(r.amount, decimals),
          if (r.reference.isNotEmpty) 'reference': r.reference,
          'receipt_no': receiptNo,
          if (r.chosen != null) 'allocate': [for (final a in alloc.allocations) {'invoice_id': a.invoiceId, 'amount': a.amount}],
          if (r.mode.isPdc)
            'pdc': {
              'check_no': r.checkNo,
              'bank': r.bank,
              'check_date': r.checkDate,
              if (r.photoPath != null) 'photo_file': r.photoPath,
            },
          if (r.lat != null) 'lat': r.lat,
          if (r.lng != null) 'lng': r.lng,
        },
      );
      await db.into(db.collections).insert(CollectionsCompanion.insert(
            uuid: colUuid,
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
            modeId: r.mode.id,
            modeType: r.mode.type,
            modeName: Value(r.mode.name),
            amount: roundHalfUp(r.amount, decimals),
            reference: Value(r.reference),
            checkNo: Value(r.checkNo),
            bank: Value(r.bank),
            checkDate: Value(r.checkDate),
            photoPath: Value(r.photoPath),
            allocations: Value(jsonEncode([
              for (final a in alloc.allocations) {'invoice_id': a.invoiceId, 'invoice': invoiceNames[a.invoiceId] ?? '', 'amount': a.amount}
            ])),
            unallocated: Value(alloc.unallocated),
            balanceAfter: Value(balanceAfter),
            latitude: Value(r.lat),
            longitude: Value(r.lng),
          ));
      return (await ledger.getCollection(colUuid))!;
    });
  }
}
