/// Business dates are the phone's local calendar days written as `YYYY-MM-DD` (the format of the API plan).
String dateKey(DateTime t) {
  final l = t.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${l.year.toString().padLeft(4, '0')}-${two(l.month)}-${two(l.day)}';
}

/// Parses `YYYY-MM-DD` as a local date (midnight).
DateTime? parseDateKey(String s) {
  final p = RegExp(r'^(\d{4})-(\d{2})-(\d{2})').firstMatch(s);
  if (p == null) return null;
  return DateTime(int.parse(p.group(1)!), int.parse(p.group(2)!), int.parse(p.group(3)!));
}
