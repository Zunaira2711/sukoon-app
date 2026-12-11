
const pakistanOffset = Duration(hours: 5);

DateTime toPakistanTime(DateTime instant) => instant.toUtc().add(pakistanOffset);


String pakistanDateKey(DateTime instant) {
  final d = toPakistanTime(instant);
  final month = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '${d.year}-$month-$day';
}

int daysBetween(String fromKey, String toKey) {
  final from = DateTime.parse(fromKey);
  final to = DateTime.parse(toKey);
  return to.difference(from).inDays;
}