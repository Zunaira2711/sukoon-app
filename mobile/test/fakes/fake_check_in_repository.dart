import 'package:sukoon/core/error/failure.dart';
import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/checkin/domain/entities/check_in.dart';
import 'package:sukoon/features/checkin/domain/entities/streak.dart';
import 'package:sukoon/features/checkin/domain/repositories/check_in_repository.dart';
import 'package:sukoon/features/checkin/domain/rules/streak_rules.dart';

/// A pretend CheckInRepository. One check-in per ID, like Firestore.
class FakeCheckInRepository implements CheckInRepository {
  final checkIns = <String, CheckIn>{};
  final streaks = <String, Streak>{};

  @override
  Future<Result<Streak>> submitCheckIn(CheckIn checkIn) async {
    if (checkIns.containsKey(checkIn.id)) {
      return const Err(CheckInAlreadyExists());
    }
    checkIns[checkIn.id] = checkIn;

    final patientId = checkIn.patientId;
    final streak = StreakRules.afterCheckIn(
      streaks[patientId] ?? Streak.none(patientId),
      checkIn.dateKey,
    );
    streaks[patientId] = streak;
    return Ok(streak);
  }

  @override
  Stream<CheckIn?> watchCheckIn({
    required String patientId,
    required String dateKey,
  }) =>
      Stream.value(checkIns['${patientId}_$dateKey']);

  @override
  Stream<Streak> watchStreak(String patientId) =>
      Stream.value(streaks[patientId] ?? Streak.none(patientId));
}
