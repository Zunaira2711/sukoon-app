import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/core/clock.dart';
import 'package:sukoon/core/date_helpers.dart';

/// Check-ins are saved under the date in Pakistan (UTC+5), so these tests
/// make sure the day changes at midnight in Pakistan, not midnight UTC.
void main() {
  test('one minute before midnight in Pakistan is still the same day', () {
    final clock = FixedClock(DateTime.utc(2026, 12, 31, 18, 59));
    expect(pakistanDateKey(clock.now()), '2026-12-31');
  });

  test('midnight in Pakistan starts the next day', () {
    final clock = FixedClock(DateTime.utc(2026, 12, 31, 19, 0));
    expect(pakistanDateKey(clock.now()), '2027-01-01');
  });

  test('months and days are written with two digits', () {
    expect(pakistanDateKey(DateTime.utc(2027, 2, 3, 8)), '2027-02-03');
  });

  test('daysBetween counts across the end of a year', () {
    expect(daysBetween('2026-12-30', '2027-01-02'), 3);
  });
}