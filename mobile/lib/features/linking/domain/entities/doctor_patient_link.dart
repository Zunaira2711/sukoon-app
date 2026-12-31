/// The connection between one patient and one doctor.
///
/// Saved in Firestore at links/{patientId}. Because the patient's ID is the
/// document's ID, a patient can only ever have one link.
class DoctorPatientLink {
  const DoctorPatientLink({
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    required this.isActive,
    required this.linkedAt,
  });

  final String patientId;
  final String patientName;
  final String doctorId;
  final String doctorName;
  final bool isActive;
  final DateTime linkedAt;
}
