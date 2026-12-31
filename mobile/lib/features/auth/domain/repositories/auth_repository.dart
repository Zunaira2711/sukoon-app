import '../../../../core/result.dart';
import '../entities/app_user.dart';
import '../entities/consent.dart';
import '../entities/doctor_profile.dart';

/// What the app needs for accounts. Firebase does the real work, in data/.
abstract interface class AuthRepository {
  /// The signed-in user, live. Gives null when nobody is signed in.
  Stream<AppUser?> watchCurrentUser();

  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  });

  /// Creates the account. For a doctor, it also creates their DoctorProfile.
  Future<Result<AppUser>> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  });

  Future<Result<void>> signOut();

  /// The user's consent, live. Gives null if they have not agreed yet.
  Stream<Consent?> watchConsent(String userId);

  Future<Result<void>> saveConsent(Consent consent);

  /// The doctor's profile, or null if there isn't one.
  Future<Result<DoctorProfile?>> getDoctorProfile(String doctorId);
}
