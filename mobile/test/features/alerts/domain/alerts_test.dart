import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/core/clock.dart';
import 'package:sukoon/features/alerts/domain/entities/doctor_alert.dart';
import 'package:sukoon/features/alerts/domain/rules/alert_rules.dart';
import 'package:sukoon/features/alerts/domain/usecases/build_doctor_alerts.dart';
import 'package:sukoon/features/checkin/domain/entities/check_in.dart';
import 'package:sukoon/features/crisis/domain/entities/crisis_event.dart';

import '../../../fakes/sample_data.dart';

void main() {
  group('Worsening mood (2 or below for 3 days in a row)', () {
    test('alerts after three low days in a row, in any order', () {
      expect(
        AlertRules.hasWorseningMood([
          sampleCheckIn('2026-12-31', mood: 1),
          sampleCheckIn('2026-12-29', mood: 2),
          sampleCheckIn('2026-12-30', mood: 2),
        ]),
        isTrue,
      );
    });

    test('does not alert after only two low days', () {
      expect(
        AlertRules.hasWorseningMood([
          sampleCheckIn('2026-12-30', mood: 1),
          sampleCheckIn('2026-12-31', mood: 1),
        ]),
        isFalse,
      );
    });

    test('does not alert if one of the days was a 3', () {
      expect(
        AlertRules.hasWorseningMood([
          sampleCheckIn('2026-12-29', mood: 2),
          sampleCheckIn('2026-12-30', mood: 3),
          sampleCheckIn('2026-12-31', mood: 2),
        ]),
        isFalse,
      );
    });

    test('does not alert if a day is missing in between', () {
      expect(
        AlertRules.hasWorseningMood([
          sampleCheckIn('2026-12-28', mood: 1),
          sampleCheckIn('2026-12-30', mood: 1),
          sampleCheckIn('2026-12-31', mood: 1),
        ]),
        isFalse,
      );
    });

    test('stops once the mood gets better', () {
      expect(
        AlertRules.hasWorseningMood([
          sampleCheckIn('2026-12-28', mood: 1),
          sampleCheckIn('2026-12-29', mood: 1),
          sampleCheckIn('2026-12-30', mood: 1),
          sampleCheckIn('2026-12-31', mood: 4),
        ]),
        isFalse,
      );
    });
  });

  group('Missed check-ins (2 full days)', () {
    bool missedOnDec31({List<CheckIn> checkIns = const [], String linked = '2026-12-01'}) =>
        AlertRules.hasMissedCheckIns(
          checkIns: checkIns,
          linkedDateKey: linked,
          todayKey: '2026-12-31',
        );

    test('alerts after two full days with no check-in', () {
      expect(missedOnDec31(checkIns: [sampleCheckIn('2026-12-28')]), isTrue);
    });

    test('does not alert after one missed day, as today is not over', () {
      expect(missedOnDec31(checkIns: [sampleCheckIn('2026-12-29')]), isFalse);
    });

    test('counts from the link date if the patient never checked in', () {
      expect(missedOnDec31(linked: '2026-12-28'), isTrue);
      expect(missedOnDec31(linked: '2026-12-31'), isFalse);
    });
  });

  group('BuildDoctorAlerts', () {
    final build = BuildDoctorAlerts(clock: FixedClock(noonOnDec31));

    CrisisEvent crisisFor(String patientId, {bool isSeen = false}) =>
        CrisisEvent(
          patientId: patientId,
          patientName: 'Patient $patientId',
          dateKey: '2026-12-31',
          source: CrisisSource.emergencyButton,
          createdAt: noonOnDec31,
          doctorId: 'doctor1',
          isSeen: isSeen,
        );

    test('puts crisis first, then low mood, then missed check-ins', () {
      final alerts = build(
        patients: [
          sampleLink(patientId: 'quiet'),
          sampleLink(patientId: 'low'),
          sampleLink(patientId: 'crisis'),
        ],
        checkInsByPatient: {
          'low': [
            sampleCheckIn('2026-12-29', mood: 2),
            sampleCheckIn('2026-12-30', mood: 1),
            sampleCheckIn('2026-12-31', mood: 1),
          ],
          'crisis': [sampleCheckIn('2026-12-31')],
        },
        crisisEvents: [crisisFor('crisis')],
      );

      expect(alerts.map((alert) => alert.type), [
        AlertType.crisis,
        AlertType.worseningMood,
        AlertType.missedCheckIns,
      ]);
      expect(alerts.map((alert) => alert.patientId), ['crisis', 'low', 'quiet']);
    });

    test('leaves out crisis alerts the doctor has already seen', () {
      final alerts = build(
        patients: [sampleLink()],
        checkInsByPatient: {
          'patient1': [sampleCheckIn('2026-12-31')],
        },
        crisisEvents: [crisisFor('patient1', isSeen: true)],
      );

      expect(alerts, isEmpty);
    });

    test('shows nothing for a patient who is doing well', () {
      final alerts = build(
        patients: [sampleLink()],
        checkInsByPatient: {
          'patient1': [
            sampleCheckIn('2026-12-30'),
            sampleCheckIn('2026-12-31'),
          ],
        },
        crisisEvents: [],
      );

      expect(alerts, isEmpty);
    });
  });
}
