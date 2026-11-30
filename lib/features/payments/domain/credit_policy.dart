import 'dart:math' as math;

/// How an outlet may buy on credit (`partner.credit.mode`).
enum CreditMode {
  /// The outlet is CASH ONLY: no credit is extended.
  none,

  /// Warn and ask for a confirmation; the server flags the sale for the supervisor.
  soft,

  /// Block: the app refuses any further credit sale beyond the limit.
  hard;

  /// Parses the API string (case and spaces ignored). `null` and unknown values fall back to [soft], the default
  /// of `config.credit.default_mode`.
  static CreditMode parse(String? s) {
    switch (s?.trim().toLowerCase()) {
      case 'none':
        return CreditMode.none;
      case 'hard':
        return CreditMode.hard;
      default:
        return CreditMode.soft;
    }
  }
}

/// Why a credit decision is not a plain "allowed".
enum CreditReason {
  /// `features.allow_credit_sales` is off for the whole company.
  creditDisabled,

  /// The outlet mode is [CreditMode.none].
  cashOnly,

  /// The partner is blocked by the office.
  customerBlocked,

  /// The oldest open invoice is older than `credit.block_when_overdue_days`.
  overdue,

  /// The exposure after this document would exceed the credit limit.
  limitExceeded,
}

/// The verdict of [CreditPolicy.evaluate].
enum CreditStatus {
  /// The document may be saved as is.
  allowed,

  /// Allowed only after the salesman confirms (soft mode).
  warn,

  /// Not allowed: the unpaid part must be paid now.
  blocked,
}

/// The credit state of one outlet as last synced from the server (`partner.credit`, `partner.blocked`,
/// `partner.open_invoices`).
class OutletCredit {
  /// Creates the server view of an outlet's credit.
  const OutletCredit({
    required this.mode,
    this.limit = 0,
    this.balance = 0,
    this.overdue = 0,
    this.pdcPending = 0,
    this.exposure = 0,
    this.blocked = false,
    this.blockedReason = '',
    this.oldestOverdueDays = 0,
  });

  /// Builds the view from the partner JSON. [today] is needed to age the open invoices. A missing `credit`
  /// object means [CreditMode.parse]`(defaultMode)` with a limit of 0.
  factory OutletCredit.fromPartnerJson(Map<String, dynamic> partner, DateTime today, {String? defaultMode}) {
    final credit = partner['credit'] is Map ? Map<String, dynamic>.from(partner['credit'] as Map) : const <String, dynamic>{};
    double num0(Object? v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;
    final invoices = <Map<String, dynamic>>[];
    final raw = partner['open_invoices'];
    if (raw is List) {
      for (final i in raw) {
        if (i is Map) invoices.add(Map<String, dynamic>.from(i));
      }
    }
    final balance = num0(credit['balance']);
    final pdc = num0(credit['pdc_pending']);
    return OutletCredit(
      mode: CreditMode.parse(credit['mode']?.toString() ?? defaultMode),
      limit: num0(credit['limit']),
      balance: balance,
      overdue: num0(credit['overdue']),
      pdcPending: pdc,
      exposure: credit.containsKey('exposure') ? num0(credit['exposure']) : balance,
      blocked: partner['blocked'] == true,
      blockedReason: (partner['blocked_reason'] ?? '').toString(),
      oldestOverdueDays: CreditPolicy.oldestOverdueDays(invoices, today),
    );
  }

  /// Credit mode of the outlet.
  final CreditMode mode;

  /// Credit limit; 0 means "no limit set".
  final double limit;

  /// Receivable balance at the last sync.
  final double balance;

  /// Part of the balance that is past due.
  final double overdue;

  /// Post-dated checks received but not yet cleared.
  final double pdcPending;

  /// Server exposure: the receivable balance (pending post-dated checks are already inside it, never added on top).
  final double exposure;

  /// True when the office blocked the customer.
  final bool blocked;

  /// Why the customer is blocked (shown to the salesman).
  final String blockedReason;

  /// Age in days of the oldest overdue invoice (see [CreditPolicy.oldestOverdueDays]).
  final int oldestOverdueDays;
}

/// The effect of the documents that exist only on the phone (not yet synced) on one outlet.
class LedgerEffects {
  /// Creates the local effects.
  const LedgerEffects({this.balanceDelta = 0, this.pdcDelta = 0});

  /// + unpaid part of unsynced sales (total - cash - digital, so credit AND post-dated-check parts stay on the
  /// balance), - unsynced cash/digital collections, - unsynced credit notes.
  final double balanceDelta;

  /// + unsynced PDC amounts (sales and collections): informational only (the pending checks shown on the outlet). A
  /// post-dated check is NOT cash, it does not reduce the balance, and it is NEVER added to the exposure (the invoice
  /// stays open, so the check is already inside the balance).
  final double pdcDelta;
}

/// Company-wide credit switches (`features.allow_credit_sales`, `credit.block_when_overdue_days`).
class CreditRules {
  /// Creates the rules.
  const CreditRules({this.allowCreditSales = true, this.blockWhenOverdueDays = 0});

  /// False when the company forbids credit sales altogether.
  final bool allowCreditSales;

  /// Credit is refused (hard) or warned (soft) when the oldest open invoice is more than this many days overdue;
  /// 0 disables the check.
  final int blockWhenOverdueDays;
}

/// The result of [CreditPolicy.evaluate], with the numbers the UI shows.
class CreditDecision {
  /// Creates a decision.
  const CreditDecision({
    required this.status,
    required this.reasons,
    required this.balance,
    required this.exposure,
    required this.exposureAfter,
    required this.limit,
    required this.available,
  });

  /// Worst status over all reasons.
  final CreditStatus status;

  /// Every rule that applied, in rule order.
  final List<CreditReason> reasons;

  /// Server balance + local balance delta.
  final double balance;

  /// Server exposure + local balance delta + local PDC delta.
  final double exposure;

  /// [exposure] + the new unpaid amount.
  final double exposureAfter;

  /// The credit limit (0 = none).
  final double limit;

  /// `max(0, limit - exposure)`, only meaningful when [limit] > 0.
  final double available;

  /// False only when [status] is [CreditStatus.blocked].
  bool get allowed => status != CreditStatus.blocked;
}

/// Decides whether a document may leave part of its total unpaid.
class CreditPolicy {
  const CreditPolicy._();

  static const double _eps = 1e-9;

  /// [newUnpaid] is the part of the new document that will NOT be paid in cash/digital now (credit + PDC).
  /// A [newUnpaid] <= 0 is always allowed: a cash sale is never blocked, not even for a blocked outlet.
  ///
  /// Rules, in this order, all accumulated into `reasons` (status = worst):
  /// 1. `rules.allowCreditSales` false -> blocked (creditDisabled)
  /// 2. outlet blocked -> blocked (customerBlocked)
  /// 3. mode none -> blocked (cashOnly); the checks below do not apply to cash-only outlets
  /// 4. `rules.blockWhenOverdueDays > 0` and `oldestOverdueDays` greater than it -> hard: blocked, soft: warn (overdue)
  /// 5. limit: hard with limit > 0 and `exposureAfter > limit` -> blocked; hard with limit == 0 means no credit at
  ///    all -> blocked; soft with limit > 0 and `exposureAfter > limit` -> warn (limitExceeded). Exactly reaching
  ///    the limit is allowed.
  static CreditDecision evaluate({
    required OutletCredit outlet,
    required LedgerEffects pending,
    required double newUnpaid,
    required CreditRules rules,
  }) {
    final balance = outlet.balance + pending.balanceDelta;
    final exposure = outlet.exposure + pending.balanceDelta;
    final unpaid = newUnpaid.isNaN ? 0.0 : newUnpaid;
    final exposureAfter = exposure + unpaid;
    final available = outlet.limit > 0 ? math.max(0.0, outlet.limit - exposure) : 0.0;

    CreditDecision decision(CreditStatus status, List<CreditReason> reasons) => CreditDecision(
          status: status,
          reasons: List.unmodifiable(reasons),
          balance: balance,
          exposure: exposure,
          exposureAfter: exposureAfter,
          limit: outlet.limit,
          available: available,
        );

    if (unpaid <= _eps) return decision(CreditStatus.allowed, const []);

    final reasons = <CreditReason>[];
    var blocked = false;
    var warn = false;

    if (!rules.allowCreditSales) {
      reasons.add(CreditReason.creditDisabled);
      blocked = true;
    }
    if (outlet.blocked) {
      reasons.add(CreditReason.customerBlocked);
      blocked = true;
    }
    if (outlet.mode == CreditMode.none) {
      reasons.add(CreditReason.cashOnly);
      blocked = true;
    } else {
      if (rules.blockWhenOverdueDays > 0 && outlet.oldestOverdueDays > rules.blockWhenOverdueDays) {
        reasons.add(CreditReason.overdue);
        if (outlet.mode == CreditMode.hard) {
          blocked = true;
        } else {
          warn = true;
        }
      }
      if (outlet.mode == CreditMode.hard) {
        if (outlet.limit <= 0 || exposureAfter > outlet.limit + _eps) {
          reasons.add(CreditReason.limitExceeded);
          blocked = true;
        }
      } else if (outlet.limit > 0 && exposureAfter > outlet.limit + _eps) {
        reasons.add(CreditReason.limitExceeded);
        warn = true;
      }
    }

    final status = blocked ? CreditStatus.blocked : (warn ? CreditStatus.warn : CreditStatus.allowed);
    return decision(status, reasons);
  }

  /// Whole days between the oldest invoice past due (due date < [today], residual > 0) and [today]; 0 when none.
  /// [openInvoices] are the partner JSON maps (`{'due': 'YYYY-MM-DD', 'residual': 450.0, ...}`); invoices without a
  /// parsable due date or without a residual are ignored. The time of day of [today] is ignored.
  static int oldestOverdueDays(List<Map<String, dynamic>> openInvoices, DateTime today) {
    final day = DateTime.utc(today.year, today.month, today.day);
    var oldest = 0;
    for (final inv in openInvoices) {
      final residualRaw = inv['residual'];
      final residual = residualRaw is num ? residualRaw.toDouble() : double.tryParse('$residualRaw') ?? 0;
      if (residual <= _eps) continue;
      final dueRaw = inv['due'];
      if (dueRaw == null) continue;
      final parsed = DateTime.tryParse(dueRaw.toString());
      if (parsed == null) continue;
      final due = DateTime.utc(parsed.year, parsed.month, parsed.day);
      if (!due.isBefore(day)) continue;
      final days = day.difference(due).inDays;
      if (days > oldest) oldest = days;
    }
    return oldest;
  }
}
