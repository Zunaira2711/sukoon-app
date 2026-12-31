import '../../../../core/result.dart';
import '../../../crisis/domain/entities/crisis_event.dart';

/// What the doctor's dashboard needs for crisis alerts.
abstract interface class AlertRepository {
  /// Crisis events from this doctor's patients, newest first, live.
  Stream<List<CrisisEvent>> watchCrisisEvents(String doctorId);

  Future<Result<void>> markCrisisSeen(String alertId);
}
