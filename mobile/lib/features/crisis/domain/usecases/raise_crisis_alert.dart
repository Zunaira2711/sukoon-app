import '../../../../core/clock.dart';
import '../../../../core/date_helpers.dart';
import '../entities/crisis_event.dart';
import '../repositories/crisis_repository.dart';

/// Queues an alert for the patient's doctor.
///
/// It returns straight away and never waits for the internet, so it can't
/// delay the crisis screen.
class RaiseCrisisAlert {
  const RaiseCrisisAlert({
    required this._crisis,
    required this._clock,
  });

  final CrisisRepository _crisis;
  final Clock _clock;

  void call({
    required String patientId,
    required String patientName,
    required String? doctorId,
    required CrisisSource source,
  }) {
    final now = _clock.now();
    _crisis.saveCrisisAlert(
      CrisisEvent(
        patientId: patientId,
        patientName: patientName,
        dateKey: pakistanDateKey(now),
        source: source,
        createdAt: now,
        doctorId: doctorId,
      ),
    );
  }
}
