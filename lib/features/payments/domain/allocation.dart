import 'package:taqnix_van_sales_app/core/utils/money.dart';

/// An open (unpaid) invoice of a customer (`partner.open_invoices[]`).
class OpenInvoice {
  /// Creates an open invoice.
  const OpenInvoice({
    required this.id,
    required this.name,
    required this.date,
    required this.due,
    required this.total,
    required this.residual,
  });

  /// Odoo id of the invoice.
  final int id;

  /// Invoice number.
  final String name;

  /// Invoice date.
  final DateTime date;

  /// Due date (null when unknown).
  final DateTime? due;

  /// Invoice total.
  final double total;

  /// Still unpaid amount.
  final double residual;
}

/// A part of a payment applied to one invoice.
class Allocation {
  /// Creates an allocation.
  const Allocation(this.invoiceId, this.amount);

  /// The invoice that receives [amount].
  final int invoiceId;

  /// The applied amount, always > 0 and never more than the invoice residual.
  final double amount;
}

/// The outcome of allocating a payment.
class AllocationResult {
  /// Creates a result.
  const AllocationResult(this.allocations, this.unallocated);

  /// Parts applied to invoices.
  final List<Allocation> allocations;

  /// The remainder that pays no invoice: it stays as customer credit (on account).
  final double unallocated;

  /// Sum of the allocations.
  double get allocated => allocations.fold(0.0, (s, a) => s + a.amount);
}

/// Splits a collected amount over open invoices.
class PaymentAllocator {
  const PaymentAllocator._();

  static const double _eps = 1e-9;

  static int _compare(OpenInvoice a, OpenInvoice b) {
    final byDate = a.date.compareTo(b.date);
    if (byDate != 0) return byDate;
    final ad = a.due;
    final bd = b.due;
    if (ad != null || bd != null) {
      if (ad == null) return 1;
      if (bd == null) return -1;
      final byDue = ad.compareTo(bd);
      if (byDue != 0) return byDue;
    }
    return a.id.compareTo(b.id);
  }

  /// Oldest first: ordered by invoice date, then due date (invoices without one last), then id. Partial payments
  /// are allowed; whatever is left after the last invoice is `unallocated` (customer credit). Never allocates more
  /// than an invoice residual; invoices with no residual are skipped; amounts are rounded to [decimals].
  /// An [amount] <= 0 allocates nothing.
  static AllocationResult oldestFirst({required List<OpenInvoice> invoices, required double amount, int decimals = 2}) {
    var remaining = amount.isNaN || amount <= 0 ? 0.0 : roundHalfUp(amount, decimals);
    final sorted = [...invoices]..sort(_compare);
    final out = <Allocation>[];
    for (final inv in sorted) {
      if (remaining <= _eps) break;
      final residual = roundHalfUp(inv.residual, decimals);
      if (residual <= _eps) continue;
      final take = remaining < residual ? remaining : residual;
      out.add(Allocation(inv.id, take));
      remaining = roundHalfUp(remaining - take, decimals);
    }
    return AllocationResult(List.unmodifiable(out), remaining);
  }

  /// The salesman picked specific invoices: [amounts] maps invoice id -> amount. Every picked amount must be > 0
  /// (zero entries are ignored, they mean "not picked") and at most the invoice residual; the invoice must be in
  /// [invoices]; the picked total must not exceed [paymentAmount]. Returns the allocations (oldest invoice first)
  /// plus the unallocated remainder. Throws [ArgumentError] for impossible input.
  static AllocationResult chosen({
    required List<OpenInvoice> invoices,
    required Map<int, double> amounts,
    required double paymentAmount,
    int decimals = 2,
  }) {
    if (paymentAmount.isNaN || paymentAmount < 0) {
      throw ArgumentError.value(paymentAmount, 'paymentAmount', 'must not be negative');
    }
    final byId = {for (final i in invoices) i.id: i};
    final picked = <OpenInvoice>[];
    final rounded = <int, double>{};
    for (final entry in amounts.entries) {
      final value = entry.value;
      if (value.isNaN || value.isInfinite) throw ArgumentError.value(value, 'amounts[${entry.key}]', 'is not a number');
      if (value < 0) throw ArgumentError.value(value, 'amounts[${entry.key}]', 'must be greater than zero');
      final amt = roundHalfUp(value, decimals);
      if (amt <= _eps) continue;
      final inv = byId[entry.key];
      if (inv == null) throw ArgumentError.value(entry.key, 'amounts', 'is not an open invoice of this customer');
      if (amt > roundHalfUp(inv.residual, decimals) + _eps) {
        throw ArgumentError.value(value, 'amounts[${entry.key}]', 'exceeds the residual ${inv.residual} of ${inv.name}');
      }
      picked.add(inv);
      rounded[inv.id] = amt;
    }
    picked.sort(_compare);
    final out = [for (final i in picked) Allocation(i.id, rounded[i.id]!)];
    final total = roundHalfUp(out.fold(0.0, (s, a) => s + a.amount), decimals);
    final payment = roundHalfUp(paymentAmount, decimals);
    if (total > payment + _eps) {
      throw ArgumentError.value(total, 'amounts', 'the picked invoices ($total) exceed the payment ($payment)');
    }
    return AllocationResult(List.unmodifiable(out), roundHalfUp(payment - total, decimals));
  }
}
