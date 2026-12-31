import '../../../../core/result.dart';
import '../entities/doctor_patient_link.dart';
import '../entities/invite_code.dart';

/// What the app needs for invite codes and doctor-patient links.
abstract interface class LinkRepository {
  /// Saves a new code that a doctor has just generated.
  Future<Result<void>> saveInviteCode(InviteCode inviteCode);

  /// Transaction 1: checks the code, the doctor and the patient's link, then
  /// creates the link and marks the code as used. All of it happens, or none.
  Future<Result<DoctorPatientLink>> redeemInviteCode({
    required String code,
    required String patientId,
    required String patientName,
    required DateTime now,
  });

  /// The patient's link, live. Gives null if they have no doctor yet.
  Stream<DoctorPatientLink?> watchLink(String patientId);

  /// All active patients of one doctor, live.
  Stream<List<DoctorPatientLink>> watchPatients(String doctorId);
}
