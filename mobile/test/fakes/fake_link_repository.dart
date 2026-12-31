import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/linking/domain/entities/doctor_patient_link.dart';
import 'package:sukoon/features/linking/domain/entities/invite_code.dart';
import 'package:sukoon/features/linking/domain/repositories/link_repository.dart';
import 'package:sukoon/features/linking/domain/rules/invite_code_rules.dart';

import 'fake_auth_repository.dart';

/// A pretend LinkRepository. It uses the real InviteCodeRules, just as the
/// Firestore transaction will.
class FakeLinkRepository implements LinkRepository {
  FakeLinkRepository(this._auth);

  final FakeAuthRepository _auth;
  final codes = <String, InviteCode>{};
  final links = <String, DoctorPatientLink>{};

  @override
  Future<Result<void>> saveInviteCode(InviteCode inviteCode) async {
    codes[inviteCode.code] = inviteCode;
    return const Ok(null);
  }

  @override
  Future<Result<DoctorPatientLink>> redeemInviteCode({
    required String code,
    required String patientId,
    required String patientName,
    required DateTime now,
  }) async {
    final inviteCode = codes[code];
    final doctor = _auth.doctors[inviteCode?.doctorId];

    final problem = InviteCodeRules.check(
      inviteCode: inviteCode,
      doctor: doctor,
      existingLink: links[patientId],
      now: now,
    );
    if (problem != null) return Err(problem);

    codes[code] = InviteCode(
      code: code,
      doctorId: doctor!.doctorId,
      status: InviteCodeStatus.used,
      expiresAt: inviteCode!.expiresAt,
      usedBy: patientId,
    );
    final link = DoctorPatientLink(
      patientId: patientId,
      patientName: patientName,
      doctorId: doctor.doctorId,
      doctorName: doctor.name,
      isActive: true,
      linkedAt: now,
    );
    links[patientId] = link;
    return Ok(link);
  }

  @override
  Stream<DoctorPatientLink?> watchLink(String patientId) =>
      Stream.value(links[patientId]);

  @override
  Stream<List<DoctorPatientLink>> watchPatients(String doctorId) =>
      Stream.value([
        for (final link in links.values)
          if (link.doctorId == doctorId && link.isActive) link,
      ]);
}
