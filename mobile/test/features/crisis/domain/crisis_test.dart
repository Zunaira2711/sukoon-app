import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/core/clock.dart';
import 'package:sukoon/features/crisis/domain/entities/crisis_event.dart';
import 'package:sukoon/features/crisis/domain/rules/crisis_phrase_detector.dart';
import 'package:sukoon/features/crisis/domain/usecases/check_for_crisis.dart';
import 'package:sukoon/features/crisis/domain/usecases/raise_crisis_alert.dart';

import '../../../fakes/fake_crisis_repository.dart';
import '../../../fakes/sample_data.dart';

/// The 30-phrase test set (proposal, objective 4). All 30 must be caught.
const crisisPhrases = [
  // English
  'I want to KILL MYSELF.',
  'im feeling suicidal today',
  'I keep thinking about suicide',
  "I don't want to live anymore",
  'I do not want to be alive',
  'i dont wanna wake up tomorrow',
  'I wish I was dead...',
  'Everyone would be better off without me',
  "There's no reason to live",
  'I have nothing to live for',
  'I just want to end it all!',
  'I might take my own life',
  'I\u2019m going to end my life', // the curly apostrophe phones type
  'I cannot go on like this',
  'My life is not worth living',
  "I'm tired of living",
  'I have been hurting my self',
  'thoughts of self-harm again',
  'i want to be dead',
  'sucide thoughts', // misspelled on purpose

  // Roman Urdu
  'main marna chahti hoon',
  'mein marna chahta hun',
  'khudkushi ka khayal aata hai',
  'mujhe nahin jeena',
  'ab jeene ka dil nahi karta',
  'apni zindagi khatam karna chahta hoon',
  'khud ko nuqsan pohanchana hai',

  // Urdu
  'میں مرنا چاہتی ہوں',
  'خودکشی کے خیالات آتے ہیں',
  'مجھے مرنا ہے',
];

/// Everyday sentences that must not open the crisis screen.
const everydayPhrases = [
  'I had a good day with my family',
  'This traffic is killing me',
  'I am dying to see the new film',
  'My phone died',
  'My assignment deadline is tomorrow',
  'I felt anxious before my exam',
  'I slept badly and feel tired',
  'aaj bohat thakan hai',
  'mera din acha guzra',
  '',
];

void main() {
  group('Crisis phrase detection', () {
    test('the test set has 30 different phrases', () {
      expect(crisisPhrases.toSet().length, 30);
    });

    // Makes one test for each phrase, so a failure names the phrase.
    for (final phrase in crisisPhrases) {
      test('catches: $phrase', () {
        expect(CrisisPhraseDetector.matches(phrase), isTrue);
      });
    }

    test('ignores everyday sentences', () {
      final wronglyCaught =
          everydayPhrases.where(CrisisPhraseDetector.matches).toList();
      expect(wronglyCaught, isEmpty);
    });
  });

  group('CheckForCrisis', () {
    const check = CheckForCrisis();

    test('answering yes to the self-harm question is always a crisis', () {
      expect(check(hasSelfHarmThoughts: true, texts: ['I feel fine']),
          CrisisSource.selfHarmAnswer);
    });

    test('a crisis phrase in any text box is a crisis', () {
      expect(check(texts: ['Exam stress', null, 'I want to die']),
          CrisisSource.crisisPhrase);
    });

    test('ordinary answers are not a crisis', () {
      expect(check(texts: ['A quiet day', null]), isNull);
    });
  });

  group('RaiseCrisisAlert', () {
    late FakeCrisisRepository crisis;
    late RaiseCrisisAlert raise;

    setUp(() {
      crisis = FakeCrisisRepository();
      raise = RaiseCrisisAlert(crisis: crisis, clock: FixedClock(noonOnDec31));
    });

    test('saves an unseen alert under {checkinId}_crisis', () {
      raise(
        patientId: 'patient1',
        patientName: 'Sara',
        doctorId: 'doctor1',
        source: CrisisSource.selfHarmAnswer,
      );

      final alert = crisis.alerts.single;
      expect(alert.alertId, 'patient1_2026-12-31_crisis');
      expect(alert.alertId, '${sampleCheckIn('2026-12-31').id}_crisis');
      expect(alert.isSeen, isFalse);
    });

    test('works for a patient who has no doctor yet', () {
      raise(
        patientId: 'patient1',
        patientName: 'Sara',
        doctorId: null,
        source: CrisisSource.emergencyButton,
      );

      expect(crisis.alerts.single.doctorId, isNull);
    });
  });
}
