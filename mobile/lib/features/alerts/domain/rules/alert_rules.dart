import '../../../../core/date_helpers.dart';
import '../../../checkin/domain/entities/check_in.dart';

/// The doctor's alert rules (proposal, objective 2).
class AlertRules {
  const AlertRules._();

  static const lowMood = 2;
  static const lowMoodDays = 3;
  static const missedDays = 2;

  /// True if the three latest check-ins are on three days in a row, and the
  /// mood was 2 or below on all of them.
  static bool hasWorseningMood(List<CheckIn> checkIns) {
    if (checkIns.length < lowMoodDays) return false;

    // Newest first. Date keys like '2026-12-31' sort correctly as text.
    final newestFirst = [...checkIns]
      ..sort((a, b) => b.dateKey.compareTo(a.dateKey));
    final latest = newestFirst.take(lowMoodDays).toList();

    for (var i = 0; i < latest.length; i++) {
      if (latest[i].mood > lowMood) return false;
      final isNextToPrevious = i == 0 ||
          daysBetween(latest[i].dateKey, latest[i - 1].dateKey) == 1;
      if (!isNextToPrevious) return false;
    }
    return true;
  }

  /// How many full days have passed with no check-in. Today is not counted,
  /// because the patient still has time to check in.
  ///
  /// A patient who has never checked in is counted from the day they linked.
  static int daysMissed({
    required List<CheckIn> checkIns,
    required String linkedDateKey,
    required String todayKey,
  }) {
    var lastDay = linkedDateKey;
    for (final checkIn in checkIns) {
      if (checkIn.dateKey.compareTo(lastDay) > 0) lastDay = checkIn.dateKey;
    }
    final missed = daysBetween(lastDay, todayKey) - 1;
    return missed < 0 ? 0 : missed;
  }

  static bool hasMissedCheckIns({
    required List<CheckIn> checkIns,
    required String linkedDateKey,
    required String todayKey,
  }) {
    final missed = daysMissed(
      checkIns: checkIns,
      linkedDateKey: linkedDateKey,
      todayKey: todayKey,
    );
    return missed >= missedDays;
  }
}
