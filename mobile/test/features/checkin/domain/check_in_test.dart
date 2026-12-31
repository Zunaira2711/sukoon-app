import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/core/clock.dart';
import 'package:sukoon/core/error/failure.dart';
import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/checkin/domain/entities/streak.dart';
import 'package:sukoon/features/checkin/domain/rules/streak_rules.dart';
import 'package:sukoon/features/checkin/domain/usecases/submit_check_in.dart';

import '../../../fakes/fake_check_in_repository.dart';
import '../../../fakes/sample_data.dart';

void main() {
  late FixedClock clock;
  late FakeCheckInRepository checkIns;
  late SubmitCheckIn submit;

  setUp(() {
    clock = FixedClock(noonOnDec31);
    checkIns = FakeCheckInRepository();
    submit = SubmitCheckIn(checkIns: checkIns, clock: clock);
  });

  Future<Result<Streak>> checkInWith({
    int mood = 3,
    int anxiety = 3,
    double sleepHours = 7,
    String? note,
  }) =>
      submit(
        patientId: 'patient1',
        mood: mood,
        anxiety: anxiety,
        sleepHours: sleepHours,
        hasSelfHarmThoughts: false,
        note: note,
      );

  group('Check-in validation', () {
    test('saves a valid check-in under the date in Pakistan', () async {
      expect((await checkInWith()).isOk, isTrue);
      expect(checkIns.checkIns.keys.single, 'patient1_2026-12-31');
    });

    test('accepts the lowest and highest allowed values', () async {
      expect((await checkInWith(mood: 1, anxiety: 1, sleepHours: 0)).isOk,
          isTrue);
      clock.fixed = noonOnDec31.add(const Duration(days: 1));
      expect((await checkInWith(mood: 5, anxiety: 5, sleepHours: 24)).isOk,
          isTrue);
    });

    test('refuses a mood outside 1 to 5', () async {
      expect(failureOf(await checkInWith(mood: 0)), isA<ValidationFailure>());
      expect(failureOf(await checkInWith(mood: 6)), isA<ValidationFailure>());
      expect(checkIns.checkIns, isEmpty);
    });

    test('refuses an anxiety level outside 1 to 5', () async {
      expect(
          failureOf(await checkInWith(anxiety: 0)), isA<ValidationFailure>());
      expect(
          failureOf(await checkInWith(anxiety: 6)), isA<ValidationFailure>());
    });

    test('refuses sleep outside 0 to 24 hours', () async {
      expect(failureOf(await checkInWith(sleepHours: -1)),
          isA<ValidationFailure>());
      expect(failureOf(await checkInWith(sleepHours: 25)),
          isA<ValidationFailure>());
    });

    test('refuses a note that is too long', () async {
      expect(failureOf(await checkInWith(note: 'a' * 501)),
          isA<ValidationFailure>());
    });
  });

  group('One check-in per day', () {
    test('refuses a second check-in on the same day', () async {
      await checkInWith(mood: 4);

      expect(failureOf(await checkInWith(mood: 1)), isA<CheckInAlreadyExists>());
      expect(checkIns.checkIns.values.single.mood, 4);
      expect(checkIns.streaks['patient1']!.current, 1);
    });

    test('allows a new check-in after midnight in Pakistan', () async {
      clock.fixed = DateTime.utc(2026, 12, 31, 18, 59); // 11:59 pm
      await checkInWith();
      clock.fixed = DateTime.utc(2026, 12, 31, 19, 0); // midnight

      expect((await checkInWith()).isOk, isTrue);
      expect(checkIns.checkIns.length, 2);
    });
  });

  group('Streak', () {
    test('goes up by one each day in a row', () async {
      await checkInWith();
      clock.fixed = noonOnDec31.add(const Duration(days: 1));
      await checkInWith();
      clock.fixed = noonOnDec31.add(const Duration(days: 2));

      expect(valueOf(await checkInWith()).current, 3);
    });

    test('starts again at 1 after a missed day', () async {
      await checkInWith();
      clock.fixed = noonOnDec31.add(const Duration(days: 2));

      expect(valueOf(await checkInWith()).current, 1);
    });

    test('shows 0 once a whole day has been missed', () {
      const streak = Streak(
          patientId: 'patient1', current: 5, lastDateKey: '2026-12-29');

      expect(StreakRules.currentOn('2026-12-30', streak), 5);
      expect(StreakRules.currentOn('2026-12-31', streak), 0);
    });
  });
}
