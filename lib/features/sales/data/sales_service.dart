import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../ledger/models/documents.dart';
import '../../ledger/models/exceptions.dart';
import '../../master/models/partner.dart';
import '../../payments/domain/credit_policy.dart';
import '../../session/models/remote_config.dart';
import '../../settlement/data/day_state.dart';
import '../../stock/domain/stock_math.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';
import '../domain/basket.dart';
import '../domain/receipt_number.dart';
import '../domain/tax_engine.dart';

/// One payment the salesman entered at the checkout.
class PaymentInput {
  const PaymentInput({
    required this.mode,
    required this.amount,
    this.reference = '',
    this.checkNo = '',
    this.bank = '',
    this.checkDate = '',
    this.photoPath,
  });

  final PaymentMode mode;
  final double amount;
  final String reference;
  final String checkNo;
  final String bank;

  /// `YYYY-MM-DD`.
  final String checkDate;
  final String? photoPath;
}

/// The checkout, ready to be stored.
class SaleRequest {
  const SaleRequest({
    this.kind = 'sale',
    required this.partner,
    this.visitUuid,
    required this.lines,
    this.payments = const [],
    this.change = 0,
    this.note = '',
    this.signaturePath,
    this.lat,
    this.lng,
    this.creditWarningAcknowledged = false,
  });

  /// `sale` (`van_sale`) or `booking` (`order_booking`).
  final String kind;
  final Partner partner;
  final String? visitUuid;
  final List<BasketLine> lines;
  final List<PaymentInput> payments;
  final double change;
  final String note;
  final String? signaturePath;
  final double? lat;
  final double? lng;
  final bool creditWarningAcknowledged;
}

/// Creates sales and bookings: validates, stores the receipt locally and queues the operation in ONE transaction.
class SalesService {
  SalesService({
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

  /// The amounts the credit rules look at: what stays unpaid after cash and digital payments (credit + post-dated checks).
  static double unpaidAfterNow(double total, Iterable<PaymentInput> payments) {
    final now = payments.where((p) => p.mode.isCash || p.mode.isDigital).fold(0.0, (a, p) => a + p.amount);
    return roundHalfUp(total - now, 2);
  }

  /// Credit decision for a basket total and payments (used by the checkout screen and by [create]).
  Future<CreditDecision> creditDecision({required Partner partner, required double total, required Iterable<PaymentInput> payments}) async {
    final cfg = config();
    final effects = await ledger.effectsFor(partner.id);
    return CreditPolicy.evaluate(
      outlet: partner.outletCredit(_clock()),
      pending: LedgerEffects(balanceDelta: effects.balanceDelta),
      newUnpaid: unpaidAfterNow(total, payments),
      rules: CreditRules(allowCreditSales: cfg.features.allowCreditSales, blockWhenOverdueDays: cfg.credit.blockWhenOverdueDays),
    );
  }

  Future<SaleBundle> create(SaleRequest r) async {
    final cfg = config();
    final decimals = cfg.currency.decimals;
    final now = _clock();
    final date = dateKey(now);
    final isSale = r.kind == 'sale';

    if (r.lines.isEmpty) throw const ValidationException('empty_basket');
    if ((await dayState.lockFor(date)).locked) throw const DayClosedException();
    if (!isSale && !cfg.features.allowBooking) throw const ValidationException('booking_disabled');
    for (final l in r.lines) {
      if (l.qty <= 0) throw const ValidationException('quantity');
      if (l.discountPct < 0 || l.discountPct > cfg.features.maxDiscountPct + 1e-9) throw const ValidationException('discount');
      if (l.priceEdited && !cfg.features.allowPriceEdit) throw const ValidationException('price_edit');
    }
    if (isSale && cfg.features.requireSignatureOnSale && (r.signaturePath == null || r.signaturePath!.isEmpty)) {
      throw const ValidationException('signature');
    }

    final amounts = r.lines.map((l) => l.amounts(decimals)).toList();
    final totals = TaxEngine.sum(amounts);
    var cash = 0.0, digital = 0.0, pdc = 0.0;
    if (isSale) {
      for (final p in r.payments) {
        if (p.amount <= 0) throw const ValidationException('payment_amount');
        if (p.mode.requiresReference && p.reference.trim().isEmpty && !p.mode.isPdc) throw const ValidationException('reference');
        if (p.mode.isPdc && (p.checkNo.trim().isEmpty || p.checkDate.trim().isEmpty)) throw const ValidationException('pdc_details');
        if (p.mode.requiresPhoto && (p.photoPath == null || p.photoPath!.isEmpty)) throw const ValidationException('photo');
        if (p.mode.isCash) cash += p.amount;
        if (p.mode.isDigital) digital += p.amount;
        if (p.mode.isPdc) pdc += p.amount;
      }
      if (cash + digital + pdc > totals.total + 1e-6) throw const ValidationException('overpaid');
    }
    cash = roundHalfUp(cash, decimals);
    digital = roundHalfUp(digital, decimals);
    pdc = roundHalfUp(pdc, decimals);
    final paidNow = roundHalfUp(cash + digital, decimals);
    final credit = roundHalfUp(totals.total - paidNow - pdc, decimals);

    if (isSale) {
      final decision = await creditDecision(partner: r.partner, total: totals.total, payments: r.payments);
      if (decision.status == CreditStatus.blocked && SalesService.unpaidAfterNow(totals.total, r.payments) > 0) {
        throw CreditBlockedException(decision);
      }
      if (decision.status == CreditStatus.warn && !r.creditWarningAcknowledged && SalesService.unpaidAfterNow(totals.total, r.payments) > 0) {
        throw CreditBlockedException(decision);
      }
    }

    final effects = await ledger.effectsFor(r.partner.id);
    final saleUuid = _uuid.v4();

    return db.transaction(() async {
      if (isSale) {
        // Re-check against the live stock inside the transaction: nothing can sneak in between.
        final stock = await ledger.effectiveStock();
        final shortages = StockMath.shortages(requestedBase: _requested(r.lines), availableBase: stock);
        if (shortages.isNotEmpty) throw StockShortageException(shortages);
      }

      final seq = await outbox.reserveSeq();
      final receiptNo = ReceiptNumber.format(devicePrefix(), seq);
      final balanceAfter = roundHalfUp(r.partner.credit.balance + effects.balanceDelta + (isSale ? credit + pdc : 0), decimals);
      final payments = isSale ? r.payments : const <PaymentInput>[];
      final payRows = [for (final p in payments) (uuid: _uuid.v4(), input: p)];

      final payload = <String, dynamic>{
        'order_uuid': saleUuid,
        if (r.visitUuid != null) 'visit_uuid': r.visitUuid,
        'partner_id': r.partner.id,
        'receipt_no': receiptNo,
        'lines': [
          for (var i = 0; i < r.lines.length; i++)
            {
              'product_id': r.lines[i].productId,
              'uom_id': r.lines[i].uom.id,
              'qty': r.lines[i].qty,
              'unit_price': r.lines[i].unitPrice,
              'discount_pct': r.lines[i].discountPct,
              'tax_ids': r.lines[i].taxIds,
              if (r.lines[i].note.isNotEmpty) 'note': r.lines[i].note,
            }
        ],
        if (isSale)
          'payments': [
            for (final p in payRows)
              {
                'payment_uuid': p.uuid,
                'mode_id': p.input.mode.id,
                'amount': roundHalfUp(p.input.amount, decimals),
                if (p.input.reference.isNotEmpty) 'reference': p.input.reference,
                if (p.input.mode.isPdc)
                  'pdc': {
                    'check_no': p.input.checkNo,
                    'bank': p.input.bank,
                    'check_date': p.input.checkDate,
                    if (p.input.photoPath != null) 'photo_file': p.input.photoPath,
                  },
              }
          ],
        if (r.note.isNotEmpty) 'note': r.note,
        'lat': r.lat ?? 0.0,
        'lng': r.lng ?? 0.0,
        if (r.signaturePath != null) 'signature_file': r.signaturePath,
        'totals': {'untaxed': totals.untaxed, 'tax': totals.tax, 'total': totals.total},
      };

      final op = await outbox.enqueue(
        type: isSale ? OpType.vanSale : OpType.orderBooking,
        partnerId: r.partner.id,
        refUuid: saleUuid,
        payload: payload,
        deviceTime: now,
        localSeq: seq,
      );

      await db.into(db.sales).insert(SalesCompanion.insert(
            uuid: saleUuid,
            opUuid: op.uuid,
            kind: Value(r.kind),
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
            untaxed: Value(totals.untaxed),
            tax: Value(totals.tax),
            total: Value(totals.total),
            paidNow: Value(paidNow),
            pdcAmount: Value(pdc),
            creditAmount: Value(isSale ? credit : 0),
            changeGiven: Value(r.change),
            balanceAfter: Value(isSale ? balanceAfter : r.partner.credit.balance + effects.balanceDelta),
            note: Value(r.note),
            latitude: Value(r.lat),
            longitude: Value(r.lng),
            signaturePath: Value(r.signaturePath),
          ));
      for (var i = 0; i < r.lines.length; i++) {
        final l = r.lines[i];
        final a = amounts[i];
        await db.into(db.saleLines).insert(SaleLinesCompanion.insert(
              saleUuid: saleUuid,
              position: Value(i),
              productId: l.productId,
              name: Value(l.name),
              code: Value(l.code),
              uomId: l.uom.id,
              uomName: Value(l.uom.name),
              factor: Value(l.uom.factor),
              qty: l.qty,
              qtyBase: roundHalfUp(l.qtyBase, 6),
              unitPrice: l.unitPrice,
              discountPct: Value(l.discountPct),
              taxIds: Value(_json(l.taxIds)),
              taxPct: Value(l.taxPct),
              untaxed: Value(a.untaxed),
              tax: Value(a.tax),
              total: Value(a.total),
              note: Value(l.note),
            ));
      }
      for (final p in payRows) {
        await db.into(db.salePayments).insert(SalePaymentsCompanion.insert(
              uuid: p.uuid,
              saleUuid: saleUuid,
              modeId: p.input.mode.id,
              modeType: p.input.mode.type,
              modeName: Value(p.input.mode.name),
              amount: roundHalfUp(p.input.amount, decimals),
              reference: Value(p.input.reference),
              checkNo: Value(p.input.checkNo),
              bank: Value(p.input.bank),
              checkDate: Value(p.input.checkDate),
              photoPath: Value(p.input.photoPath),
            ));
      }
      return (await ledger.getSale(saleUuid))!;
    });
  }

  Map<int, double> _requested(List<BasketLine> lines) {
    final out = <int, double>{};
    for (final l in lines) {
      out[l.productId] = (out[l.productId] ?? 0) + roundHalfUp(l.qtyBase, 6);
    }
    return out;
  }

  static String _json(List<int> ids) => '[${ids.join(',')}]';
}
