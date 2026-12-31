/// An exercise that a doctor has given to a patient.
/// Saved in Firestore at assignments/{id}.
class Assignment {
  const Assignment({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.exerciseId,
    required this.exerciseTitle,
    required this.timesPerDay,
    required this.assignedAt,
    this.note,
    this.isActive = true,
  });

  final String id;
  final String patientId;
  final String doctorId;
  final String exerciseId;
  final String exerciseTitle;
  final int timesPerDay;
  final DateTime assignedAt;

  /// A short message from the doctor.
  final String? note;

  /// False once the doctor stops the assignment.
  final bool isActive;
}
