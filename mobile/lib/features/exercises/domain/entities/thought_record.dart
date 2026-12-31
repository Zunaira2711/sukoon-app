/// A CBT thought record written by a patient.
/// Saved in Firestore at thoughtRecords/{id}.
class ThoughtRecord {
  const ThoughtRecord({
    required this.id,
    required this.patientId,
    required this.situation,
    required this.thought,
    required this.feeling,
    required this.balancedThought,
    required this.createdAt,
    this.isSharedWithDoctor = false,
  });

  final String id;
  final String patientId;

  /// What happened?
  final String situation;

  /// What went through your mind?
  final String thought;

  /// How did you feel?
  final String feeling;

  /// What is a fairer way to see it?
  final String balancedThought;

  final DateTime createdAt;

  /// Private unless the patient chooses to share it.
  final bool isSharedWithDoctor;
}
