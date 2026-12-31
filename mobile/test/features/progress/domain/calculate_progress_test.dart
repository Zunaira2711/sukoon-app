import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/features/exercises/domain/entities/exercise_log.dart';
import 'package:sukoon/features/progress/domain/usecases/calculate_progress.dart';

import '../../../fakes/sample_data.dart';

void main() {
  const calculate = CalculateProgress();

  ExerciseLog logWithId(String id) => ExerciseLog(
        id: id,
        patientId: 'patient1',
        exerciseId: 'breathing',
        dateKey: '2026-12-31',
        durationSeconds: 120,
        completedAt: noonOnDec31,
      );

  test('works out the averages', () {
    final summary = calculate(
      checkIns: [
        sampleCheckIn('2026-12-30', mood: 2, anxiety: 5, sleepHours: 6),
        sampleCheckIn('2026-12-31', mood: 5, anxiety: 2, sleepHours: 7),
      ],
      logs: [],
    );

    expect(summary.averageMood, 3.5);
    expect(summary.averageAnxiety, 3.5);
    expect(summary.averageSleepHours, 6.5);
  });

  test('counts check-ins and finished exercises', () {
    final summary = calculate(
      checkIns: [sampleCheckIn('2026-12-31')],
      logs: [logWithId('a'), logWithId('b')],
    );

    expect(summary.checkInCount, 1);
    expect(summary.exercisesCompleted, 2);
  });

  test('gives no averages when there are no check-ins', () {
    final summary = calculate(checkIns: [], logs: []);

    expect(summary.checkInCount, 0);
    expect(summary.averageMood, isNull);
    expect(summary.averageSleepHours, isNull);
  });
}
