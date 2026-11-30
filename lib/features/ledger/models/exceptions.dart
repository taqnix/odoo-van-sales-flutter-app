import '../../payments/domain/credit_policy.dart';
import '../../stock/domain/stock_math.dart';

/// The day was closed by a settlement: no new sales, returns or collections until the next day.
class DayClosedException implements Exception {
  const DayClosedException();
  @override
  String toString() => 'DayClosedException';
}

/// A van sale would take more than the van holds.
class StockShortageException implements Exception {
  const StockShortageException(this.shortages);
  final List<StockShortage> shortages;
  @override
  String toString() => 'StockShortageException(${shortages.length})';
}

/// The credit rules forbid the unpaid part of the sale.
class CreditBlockedException implements Exception {
  const CreditBlockedException(this.decision);
  final CreditDecision decision;
  @override
  String toString() => 'CreditBlockedException(${decision.reasons})';
}

/// Input that cannot be accepted (the message is a stable code, shown through a translation by the UI).
class ValidationException implements Exception {
  const ValidationException(this.code, [this.detail = '']);
  final String code;
  final String detail;
  @override
  String toString() => 'ValidationException($code $detail)';
}
