/// The numbers shown above the progress chart.
/// This is calculated from check-ins and logs, so it is never saved.
class ProgressSummary {
  const ProgressSummary({
    required this.checkInCount,
    required this.exercisesCompleted,
    this.averageMood,
    this.averageAnxiety,
    this.averageSleepHours,
  });

  final int checkInCount;
  final int exercisesCompleted;

  /// These are null when there are no check-ins to average.
  final double? averageMood;
  final double? averageAnxiety;
  final double? averageSleepHours;
}
