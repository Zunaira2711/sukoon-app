/// One patient's check-in for one day.
/// Saved in Firestore at checkins/{patientId}_{YYYY-MM-DD}.
class CheckIn {
  const CheckIn({
    required this.patientId,
    required this.dateKey,
    required this.mood,
    required this.anxiety,
    required this.sleepHours,
    required this.hasSelfHarmThoughts,
    required this.createdAt,
    this.note,
  });

  final String patientId;

  /// The date in Pakistan, e.g. '2026-12-31'.
  final String dateKey;

  /// 1 (very low) to 5 (very good).
  final int mood;

  /// 1 (calm) to 5 (very anxious).
  final int anxiety;

  final double sleepHours;

  /// The answer to the self-harm question. "Yes" opens the crisis screen.
  final bool hasSelfHarmThoughts;

  final DateTime createdAt;
  final String? note;

  /// One ID per patient per day, so a second check-in has nowhere to go.
  String get id => '${patientId}_$dateKey';
}
