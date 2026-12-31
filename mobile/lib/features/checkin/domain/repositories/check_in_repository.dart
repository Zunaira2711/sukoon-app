import '../../../../core/result.dart';
import '../entities/check_in.dart';
import '../entities/streak.dart';

/// What the app needs for daily check-ins.
abstract interface class CheckInRepository {
  /// Transaction 2: if this day has no check-in yet, saves it and updates the
  /// streak together. Gives back the new streak.
  Future<Result<Streak>> submitCheckIn(CheckIn checkIn);

  /// The check-in for one day, live. Gives null if there isn't one yet.
  Stream<CheckIn?> watchCheckIn({
    required String patientId,
    required String dateKey,
  });

  /// The patient's streak, live.
  Stream<Streak> watchStreak(String patientId);
}
