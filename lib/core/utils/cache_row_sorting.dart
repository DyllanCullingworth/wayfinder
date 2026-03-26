List<Map<String, dynamic>> sortRowsByIsoFieldDesc(
  Iterable<Map<String, dynamic>> rows,
  String field,
) {
  final sorted = List<Map<String, dynamic>>.from(rows);
  sorted.sort(
    (left, right) =>
        _parseIsoDateTime(right[field]).compareTo(_parseIsoDateTime(left[field])),
  );
  return sorted;
}

DateTime _parseIsoDateTime(Object? value) {
  if (value is String) {
    return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
  }
  if (value is DateTime) {
    return value;
  }
  return DateTime.fromMillisecondsSinceEpoch(0);
}
