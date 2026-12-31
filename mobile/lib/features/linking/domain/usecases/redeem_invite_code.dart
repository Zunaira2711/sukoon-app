import '../../../../core/clock.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/result.dart';
import '../entities/doctor_patient_link.dart';
import '../repositories/link_repository.dart';
import '../rules/invite_code_rules.dart';

/// A patient types in a doctor's code to connect to them.
///
/// The repository does the work in one transaction, using
/// [InviteCodeRules.check] to decide if the link is allowed.
class RedeemInviteCode {
  const RedeemInviteCode({
    required this._links,
    required this._clock,
  });

  final LinkRepository _links;
  final Clock _clock;

  Future<Result<DoctorPatientLink>> call({
    required String typedCode,
    required String patientId,
    required String patientName,
  }) async {
    final code = InviteCodeRules.clean(typedCode);
    if (code.isEmpty) {
      return const Err(ValidationFailure("Please enter your doctor's code."));
    }

    return _links.redeemInviteCode(
      code: code,
      patientId: patientId,
      patientName: patientName,
      now: _clock.now(),
    );
  }
}
