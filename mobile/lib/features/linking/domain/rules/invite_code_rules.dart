import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/doctor_profile.dart';
import '../entities/doctor_patient_link.dart';
import '../entities/invite_code.dart';

/// The rules for linking a patient to a doctor.
///
/// The Firestore transaction calls [check] with the data it has just read, so
/// the app and the unit tests use exactly the same rules.
class InviteCodeRules {
  const InviteCodeRules._();

  /// A new code works for this long.
  static const validFor = Duration(days: 7);

  /// Tidies what the patient typed: ' sukoon-26 ' becomes 'SUKOON26'.
  static String clean(String typed) =>
      typed.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');

  /// Gives back the reason the patient can't be linked, or null if they can.
  static Failure? check({
    required InviteCode? inviteCode,
    required DoctorProfile? doctor,
    required DoctorPatientLink? existingLink,
    required DateTime now,
  }) {
    // Checked first, so a patient who taps twice sees "You are already
    // connected" instead of "This code has already been used".
    if (existingLink != null && existingLink.isActive) {
      return const PatientAlreadyLinked();
    }
    if (inviteCode == null) return const InviteCodeNotFound();
    if (inviteCode.isUsed) return const InviteCodeAlreadyUsed();
    if (inviteCode.isExpiredAt(now)) return const InviteCodeExpired();
    if (doctor == null || !doctor.isVerified) return const DoctorNotVerified();
    return null;
  }
}
