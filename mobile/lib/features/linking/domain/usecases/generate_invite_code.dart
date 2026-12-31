import 'dart:math';

import '../../../../core/clock.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/result.dart';
import '../../../auth/domain/entities/doctor_profile.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../entities/invite_code.dart';
import '../repositories/link_repository.dart';
import '../rules/invite_code_rules.dart';

/// A verified doctor creates a single-use code for one new patient.
class GenerateInviteCode {
  GenerateInviteCode({
    required this._links,
    required this._auth,
    required this._clock,
    Random? random,
  }) : _random = random ?? Random.secure();

  final LinkRepository _links;
  final AuthRepository _auth;
  final Clock _clock;
  final Random _random;

  static const codeLength = 8;

  /// No 0/O or 1/I/L, because they are easy to mix up when typing.
  static const letters = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';

  Future<Result<InviteCode>> call(String doctorId) async {
    final DoctorProfile? doctor;
    switch (await _auth.getDoctorProfile(doctorId)) {
      case Ok(:final value):
        doctor = value;
      case Err(:final failure):
        return Err(failure);
    }
    if (doctor == null || !doctor.isVerified) {
      return const Err(DoctorNotVerified());
    }

    final inviteCode = InviteCode(
      code: _randomCode(),
      doctorId: doctorId,
      status: InviteCodeStatus.active,
      expiresAt: _clock.now().add(InviteCodeRules.validFor),
    );

    return switch (await _links.saveInviteCode(inviteCode)) {
      Ok() => Ok(inviteCode),
      Err(:final failure) => Err(failure),
    };
  }

  String _randomCode() => List.generate(
        codeLength,
        (_) => letters[_random.nextInt(letters.length)],
      ).join();
}
