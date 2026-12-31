/// A doctor's professional details. Saved in Firestore at doctors/{doctorId}.
class DoctorProfile {
  const DoctorProfile({
    required this.doctorId,
    required this.name,
    required this.isVerified,
  });

  final String doctorId;
  final String name;

  /// Patients can only link to a verified doctor.
  /// Demo shortcut: this is set to true automatically at sign-up.
  final bool isVerified;
}
