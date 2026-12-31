import '../../../checkin/domain/entities/check_in.dart';
import '../../../exercises/domain/entities/exercise_log.dart';
import '../entities/progress_summary.dart';

/// Works out the averages and totals shown on the progress screen.
class CalculateProgress {
  const CalculateProgress();

  ProgressSummary call({
    required List<CheckIn> checkIns,
    required List<ExerciseLog> logs,
  }) {
    return ProgressSummary(
      checkInCount: checkIns.length,
      exercisesCompleted: logs.length,
      averageMood: _average(checkIns.map((c) => c.mood)),
      averageAnxiety: _average(checkIns.map((c) => c.anxiety)),
      averageSleepHours: _average(checkIns.map((c) => c.sleepHours)),
    );
  }

  /// Null when there is nothing to average, because dividing by 0 is invalid.
  double? _average(Iterable<num> values) {
    if (values.isEmpty) return null;
    return values.reduce((a, b) => a + b) / values.length;
  }
}
