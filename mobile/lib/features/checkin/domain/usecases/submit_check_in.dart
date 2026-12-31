import '../../../../core/clock.dart';
import '../../../../core/date_helpers.dart';
import '../../../../core/result.dart';
import '../entities/check_in.dart';
import '../entities/streak.dart';
import '../repositories/check_in_repository.dart';
import '../rules/check_in_rules.dart';

/// Saves today's check-in and gives back the new streak.
///
/// The "one per day" rule is enforced in the repository's transaction.
///
/// This does not look for a crisis. The screen must call CheckForCrisis first,
/// so that help appears even if saving the check-in fails.
class SubmitCheckIn {
  const SubmitCheckIn({
    required this._checkIns,
    required this._clock,
  });

  final CheckInRepository _checkIns;
  final Clock _clock;

  Future<Result<Streak>> call({
    required String patientId,
    required int mood,
    required int anxiety,
    required double sleepHours,
    required bool hasSelfHarmThoughts,
    String? note,
  }) async {
    final now = _clock.now();
    final trimmedNote = note?.trim() ?? '';

    final checkIn = CheckIn(
      patientId: patientId,
      dateKey: pakistanDateKey(now),
      mood: mood,
      anxiety: anxiety,
      sleepHours: sleepHours,
      hasSelfHarmThoughts: hasSelfHarmThoughts,
      createdAt: now,
      note: trimmedNote.isEmpty ? null : trimmedNote,
    );

    final problem = CheckInRules.validate(checkIn);
    if (problem != null) return Err(problem);

    return _checkIns.submitCheckIn(checkIn);
  }
}
