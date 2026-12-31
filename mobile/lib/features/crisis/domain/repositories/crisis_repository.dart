import '../entities/crisis_event.dart';

/// Tells the patient's doctor about a crisis.
abstract interface class CrisisRepository {
  /// Queues the alert and returns straight away. It is not a Future, so no
  /// screen can wait for the internet by mistake. If the phone is offline,
  /// Firestore sends the alert when the connection comes back.
  void saveCrisisAlert(CrisisEvent event);
}
