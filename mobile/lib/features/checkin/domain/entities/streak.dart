/// How many days in a row a patient has checked in.
/// Saved in Firestore at streaks/{patientId}.
class Streak {
  const Streak({
    required this.patientId,
    required this.current,
    this.lastDateKey,
  });

  /// The starting point for a patient who has never checked in.
  const Streak.none(this.patientId)
      : current = 0,
        lastDateKey = null;

  final String patientId;
  final int current;

  /// The Pakistan date of the last check-in. Null if there isn't one.
  final String? lastDateKey;
}
