/// Decides which screen opens when the patient starts an exercise.
enum ExerciseType {
  /// The animated breathing timer.
  breathing,

  /// The CBT thought record form.
  thoughtRecord,

  /// Plain steps to read and follow, e.g. 5-4-3-2-1 grounding.
  guidedSteps,
}

/// One exercise in the library. Saved in Firestore at library/{id}.
class Exercise {
  const Exercise({
    required this.id,
    required this.title,
    required this.summary,
    required this.type,
    required this.steps,
    required this.minutes,
    this.approvedBy,
    this.approvedAt,
  });

  final String id;
  final String title;
  final String summary;
  final ExerciseType type;
  final List<String> steps;

  /// Roughly how long it takes.
  final int minutes;

  /// The clinician who approved it, and when. Both are null until approved.
  final String? approvedBy;
  final DateTime? approvedAt;

  /// Only approved exercises may be shown or assigned.
  bool get isApproved => approvedBy != null && approvedAt != null;
}
