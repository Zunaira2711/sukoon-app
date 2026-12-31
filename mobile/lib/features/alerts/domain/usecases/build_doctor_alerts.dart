import '../../../../core/clock.dart';
import '../../../../core/date_helpers.dart';
import '../../../checkin/domain/entities/check_in.dart';
import '../../../crisis/domain/entities/crisis_event.dart';
import '../../../linking/domain/entities/doctor_patient_link.dart';
import '../entities/doctor_alert.dart';
import '../rules/alert_rules.dart';

/// Builds the alert list for the doctor's dashboard, most urgent first:
/// crisis, then worsening mood, then missed check-ins.
class BuildDoctorAlerts {
  const BuildDoctorAlerts({required this._clock});

  final Clock _clock;

  List<DoctorAlert> call({
    required List<DoctorPatientLink> patients,

    /// Each patient's recent check-ins, found by patient ID.
    required Map<String, List<CheckIn>> checkInsByPatient,
    required List<CrisisEvent> crisisEvents,
  }) {
    final todayKey = pakistanDateKey(_clock.now());

    // Alerts the doctor has already opened are left out. Newest first.
    final newCrises = crisisEvents.where((event) => !event.isSeen).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final worseningMood = <DoctorAlert>[];
    final missedCheckIns = <DoctorAlert>[];

    for (final patient in patients.where((link) => link.isActive)) {
      final checkIns = checkInsByPatient[patient.patientId] ?? const [];

      if (AlertRules.hasWorseningMood(checkIns)) {
        worseningMood.add(DoctorAlert(
          type: AlertType.worseningMood,
          patientId: patient.patientId,
          patientName: patient.patientName,
          message: 'Mood was ${AlertRules.lowMood} or below for '
              '${AlertRules.lowMoodDays} days in a row.',
        ));
      }

      final linkedDateKey = pakistanDateKey(patient.linkedAt);
      if (AlertRules.hasMissedCheckIns(
        checkIns: checkIns,
        linkedDateKey: linkedDateKey,
        todayKey: todayKey,
      )) {
        final missed = AlertRules.daysMissed(
          checkIns: checkIns,
          linkedDateKey: linkedDateKey,
          todayKey: todayKey,
        );
        missedCheckIns.add(DoctorAlert(
          type: AlertType.missedCheckIns,
          patientId: patient.patientId,
          patientName: patient.patientName,
          message: 'No check-in for $missed days.',
        ));
      }
    }

    return [
      for (final event in newCrises)
        DoctorAlert(
          type: AlertType.crisis,
          patientId: event.patientId,
          patientName: event.patientName,
          message: _crisisMessage(event.source),
          crisisAlertId: event.alertId,
        ),
      ...worseningMood,
      ...missedCheckIns,
    ];
  }

  String _crisisMessage(CrisisSource source) => switch (source) {
        CrisisSource.emergencyButton => 'Opened the emergency help screen.',
        CrisisSource.selfHarmAnswer =>
          'Answered yes to the self-harm question.',
        CrisisSource.crisisPhrase => 'Wrote something that may mean self-harm.',
      };
}
