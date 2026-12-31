import '../../../../core/date_helpers.dart';
import '../entities/streak.dart';

/// How the check-in streak goes up, and when it starts again.
class StreakRules {
  const StreakRules._();

  /// The new streak after a check-in on [dateKey].
  static Streak afterCheckIn(Streak streak, String dateKey) {
    final last = streak.lastDateKey;

    // Already counted today, so nothing changes.
    if (last == dateKey) return streak;

    final checkedInYesterday = last != null && daysBetween(last, dateKey) == 1;
    return Streak(
      patientId: streak.patientId,
      current: checkedInYesterday ? streak.current + 1 : 1,
      lastDateKey: dateKey,
    );
  }

  /// The number to show on screen. The saved streak only changes when the
  /// patient checks in, so after a missed day it must be shown as 0.
  static int currentOn(String todayKey, Streak streak) {
    final last = streak.lastDateKey;
    if (last == null || daysBetween(last, todayKey) > 1) return 0;
    return streak.current;
  }
}
