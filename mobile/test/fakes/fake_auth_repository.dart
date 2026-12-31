import 'package:sukoon/core/error/failure.dart';
import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/auth/domain/entities/app_user.dart';
import 'package:sukoon/features/auth/domain/entities/consent.dart';
import 'package:sukoon/features/auth/domain/entities/doctor_profile.dart';
import 'package:sukoon/features/auth/domain/repositories/auth_repository.dart';

/// A pretend AuthRepository that keeps everything in memory.
class FakeAuthRepository implements AuthRepository {
  final doctors = <String, DoctorProfile>{};
  final consents = <String, Consent>{};
  final _usersByEmail = <String, AppUser>{};
  final _passwords = <String, String>{};
  AppUser? currentUser;

  @override
  Stream<AppUser?> watchCurrentUser() => Stream.value(currentUser);

  @override
  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  }) async {
    final user = _usersByEmail[email];
    if (user == null || _passwords[email] != password) {
      return const Err(AuthFailure('Wrong email or password.'));
    }
    currentUser = user;
    return Ok(user);
  }

  @override
  Future<Result<AppUser>> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    if (_usersByEmail.containsKey(email)) {
      return const Err(AuthFailure('This email already has an account.'));
    }
    final user = AppUser(
      id: 'user${_usersByEmail.length + 1}',
      name: name,
      email: email,
      role: role,
    );
    _usersByEmail[email] = user;
    _passwords[email] = password;
    currentUser = user;
    if (user.isDoctor) {
      doctors[user.id] =
          DoctorProfile(doctorId: user.id, name: name, isVerified: true);
    }
    return Ok(user);
  }

  @override
  Future<Result<void>> signOut() async {
    currentUser = null;
    return const Ok(null);
  }

  @override
  Stream<Consent?> watchConsent(String userId) =>
      Stream.value(consents[userId]);

  @override
  Future<Result<void>> saveConsent(Consent consent) async {
    consents[consent.userId] = consent;
    return const Ok(null);
  }

  @override
  Future<Result<DoctorProfile?>> getDoctorProfile(String doctorId) async =>
      Ok(doctors[doctorId]);
}
