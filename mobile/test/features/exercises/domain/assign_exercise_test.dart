import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/core/clock.dart';
import 'package:sukoon/core/error/failure.dart';
import 'package:sukoon/features/exercises/domain/entities/exercise.dart';
import 'package:sukoon/features/exercises/domain/usecases/assign_exercise.dart';

import '../../../fakes/fake_exercise_repository.dart';
import '../../../fakes/sample_data.dart';

void main() {
  late FakeExerciseRepository exercises;
  late AssignExercise assign;

  setUp(() {
    exercises = FakeExerciseRepository();
    assign = AssignExercise(exercises: exercises, clock: FixedClock(noonOnDec31));

    exercises.library['breathing'] = Exercise(
      id: 'breathing',
      title: 'Calm breathing',
      summary: 'Slow, steady breaths.',
      type: ExerciseType.breathing,
      steps: const [],
      minutes: 2,
      approvedBy: 'Demo Clinician (sample)',
      approvedAt: noonOnDec31,
    );
    exercises.library['draft'] = const Exercise(
      id: 'draft',
      title: 'Not approved yet',
      summary: '',
      type: ExerciseType.guidedSteps,
      steps: [],
      minutes: 5,
    );
  });

  test('gives an approved exercise to the linked patient', () async {
    final assignment = valueOf(await assign(
      link: sampleLink(),
      exerciseId: 'breathing',
      timesPerDay: 2,
      note: ' Try it before bed. ',
    ));

    expect(assignment.patientId, 'patient1');
    expect(assignment.doctorId, 'doctor1');
    expect(assignment.exerciseTitle, 'Calm breathing');
    expect(assignment.note, 'Try it before bed.');
    expect(exercises.assignments.length, 1);
  });

  test('refuses an exercise that no clinician has approved', () async {
    final result = await assign(
        link: sampleLink(), exerciseId: 'draft', timesPerDay: 1);

    expect(failureOf(result), isA<ValidationFailure>());
    expect(exercises.assignments, isEmpty);
  });

  test('refuses an exercise that is not in the library', () async {
    final result = await assign(
        link: sampleLink(), exerciseId: 'unknown', timesPerDay: 1);

    expect(failureOf(result), isA<ValidationFailure>());
  });

  test('refuses fewer than 1 or more than 5 times a day', () async {
    for (final times in [0, 6]) {
      final result = await assign(
          link: sampleLink(), exerciseId: 'breathing', timesPerDay: times);
      expect(failureOf(result), isA<ValidationFailure>());
    }
  });

  test('refuses a patient whose link has ended', () async {
    final result = await assign(
      link: sampleLink(isActive: false),
      exerciseId: 'breathing',
      timesPerDay: 1,
    );

    expect(failureOf(result), isA<ValidationFailure>());
  });
}
