/// A record that a patient finished an exercise.
/// Saved in Firestore at exerciseLogs/{id}.
class ExerciseLog {
  const ExerciseLog({
    required this.id,
    required this.patientId,
    required this.exerciseId,
    required this.dateKey,
    required this.durationSeconds,
    required this.completedAt,
  });

  final String id;
  final String patientId;
  final String exerciseId;

  /// The date in Pakistan, e.g. '2026-12-31'.
  final String dateKey;
  final int durationSeconds;
  final DateTime completedAt;
}
