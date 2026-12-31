import '../../../checkin/domain/entities/check_in.dart';
import '../../../exercises/domain/entities/exercise_log.dart';

/// Reads a patient's history for the charts and the doctor's alerts.
/// It only reads. Saving happens in the checkin and exercises features.
abstract interface class ProgressRepository {
  /// Check-ins from [fromDateKey] onwards, oldest first, live.
  Stream<List<CheckIn>> watchCheckIns({
    required String patientId,
    required String fromDateKey,
  });

  /// Finished exercises from [fromDateKey] onwards, oldest first, live.
  Stream<List<ExerciseLog>> watchExerciseLogs({
    required String patientId,
    required String fromDateKey,
  });
}
