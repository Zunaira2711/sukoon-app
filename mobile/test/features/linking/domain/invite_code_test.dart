import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/core/clock.dart';
import 'package:sukoon/core/error/failure.dart';
import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/auth/domain/entities/doctor_profile.dart';
import 'package:sukoon/features/linking/domain/entities/doctor_patient_link.dart';
import 'package:sukoon/features/linking/domain/entities/invite_code.dart';
import 'package:sukoon/features/linking/domain/usecases/generate_invite_code.dart';
import 'package:sukoon/features/linking/domain/usecases/redeem_invite_code.dart';

import '../../../fakes/fake_auth_repository.dart';
import '../../../fakes/fake_link_repository.dart';
import '../../../fakes/sample_data.dart';

void main() {
  late FixedClock clock;
  late FakeAuthRepository auth;
  late FakeLinkRepository links;
  late GenerateInviteCode generate;
  late RedeemInviteCode redeem;

  // Runs before every test, so each one starts fresh.
  setUp(() {
    clock = FixedClock(noonOnDec31);
    auth = FakeAuthRepository();
    links = FakeLinkRepository(auth);
    generate = GenerateInviteCode(links: links, auth: auth, clock: clock);
    redeem = RedeemInviteCode(links: links, clock: clock);

    auth.doctors['doctor1'] = const DoctorProfile(
        doctorId: 'doctor1', name: 'Dr Ayesha', isVerified: true);
    auth.doctors['doctor2'] = const DoctorProfile(
        doctorId: 'doctor2', name: 'Dr Bilal', isVerified: true);
    auth.doctors['unverified'] = const DoctorProfile(
        doctorId: 'unverified', name: 'Dr New', isVerified: false);
  });

  Future<Result<DoctorPatientLink>> redeemAs(String patientId, String code) =>
      redeem(typedCode: code, patientId: patientId, patientName: 'Sara');

  group('GenerateInviteCode', () {
    test('gives a verified doctor an active code that lasts 7 days', () async {
      final code = valueOf(await generate('doctor1'));

      expect(code.code.length, 8);
      expect(code.status, InviteCodeStatus.active);
      expect(code.expiresAt, noonOnDec31.add(const Duration(days: 7)));
      expect(links.codes.containsKey(code.code), isTrue);
    });

    test('refuses a doctor who is not verified', () async {
      expect(failureOf(await generate('unverified')), isA<DoctorNotVerified>());
      expect(links.codes, isEmpty);
    });
  });

  group('RedeemInviteCode', () {
    test('links the patient and marks the code as used', () async {
      final code = valueOf(await generate('doctor1')).code;

      final link = valueOf(await redeemAs('patient1', code));

      expect(link.doctorId, 'doctor1');
      expect(link.isActive, isTrue);
      expect(links.codes[code]!.isUsed, isTrue);
      expect(links.codes[code]!.usedBy, 'patient1');
    });

    test('accepts small letters, spaces and dashes', () async {
      await links.saveInviteCode(InviteCode(
        code: 'SUKOON26',
        doctorId: 'doctor1',
        status: InviteCodeStatus.active,
        expiresAt: noonOnDec31.add(const Duration(days: 1)),
      ));

      expect((await redeemAs('patient1', ' sukoon-26 ')).isOk, isTrue);
    });

    test('refuses an empty code', () async {
      expect(failureOf(await redeemAs('patient1', '  ')),
          isA<ValidationFailure>());
    });

    test('refuses a code that does not exist', () async {
      expect(failureOf(await redeemAs('patient1', 'WRONG123')),
          isA<InviteCodeNotFound>());
    });

    test('refuses a code that another patient has used', () async {
      final code = valueOf(await generate('doctor1')).code;
      await redeemAs('patient1', code);

      expect(failureOf(await redeemAs('patient2', code)),
          isA<InviteCodeAlreadyUsed>());
    });

    test('refuses a code from the moment it expires', () async {
      final code = valueOf(await generate('doctor1')).code;
      clock.fixed = noonOnDec31.add(const Duration(days: 7));

      expect(failureOf(await redeemAs('patient1', code)),
          isA<InviteCodeExpired>());
    });

    test('refuses a code from a doctor who is not verified', () async {
      await links.saveInviteCode(InviteCode(
        code: 'NOTYET22',
        doctorId: 'unverified',
        status: InviteCodeStatus.active,
        expiresAt: noonOnDec31.add(const Duration(days: 1)),
      ));

      expect(failureOf(await redeemAs('patient1', 'NOTYET22')),
          isA<DoctorNotVerified>());
    });

    test('never links one patient to two doctors', () async {
      final first = valueOf(await generate('doctor1')).code;
      final second = valueOf(await generate('doctor2')).code;
      await redeemAs('patient1', first);

      expect(failureOf(await redeemAs('patient1', second)),
          isA<PatientAlreadyLinked>());
      expect(links.links['patient1']!.doctorId, 'doctor1');
      expect(links.codes[second]!.isUsed, isFalse);
    });
  });
}
