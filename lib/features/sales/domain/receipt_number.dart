/// Receipt / document numbers: `{device prefix}-{local_seq padded to 6}`.
class ReceiptNumber {
  const ReceiptNumber._();

  /// `format('V01', 123) == 'V01-000123'`. The sequence is padded to 6 digits and never truncated (1234567 stays
  /// `1234567`). An empty [prefix] gives just the padded number. [localSeq] is the immutable per-device
  /// `local_seq` of the operation that carries the document, so the number never changes after it was printed.
  /// Throws [ArgumentError] for a negative sequence.
  static String format(String prefix, int localSeq) {
    if (localSeq < 0) throw ArgumentError.value(localSeq, 'localSeq', 'must not be negative');
    final padded = localSeq.toString().padLeft(6, '0');
    return prefix.isEmpty ? padded : '$prefix-$padded';
  }

  /// Parses a number written by [format] back to its sequence: the digits after the last dash (or the whole text
  /// when it has no dash). Returns null when there are no digits there.
  static int? parseSeq(String receiptNo) {
    final text = receiptNo.trim();
    final dash = text.lastIndexOf('-');
    final tail = dash >= 0 ? text.substring(dash + 1) : text;
    if (tail.isEmpty || !RegExp(r'^\d+$').hasMatch(tail)) return null;
    return int.tryParse(tail);
  }
}
