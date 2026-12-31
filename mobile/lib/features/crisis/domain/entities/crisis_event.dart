/// What opened the crisis screen.
enum CrisisSource { emergencyButton, selfHarmAnswer, crisisPhrase }

/// A moment when a patient may need urgent help.
/// Saved in Firestore at alerts/{patientId}_{YYYY-MM-DD}_crisis.
class CrisisEvent {
  const CrisisEvent({
    required this.patientId,
    required this.patientName,
    required this.dateKey,
    required this.source,
    required this.createdAt,
    this.doctorId,
    this.isSeen = false,
  });

  final String patientId;
  final String patientName;

  /// The date in Pakistan, e.g. '2026-12-31'.
  final String dateKey;

  final CrisisSource source;
  final DateTime createdAt;

  /// Null if the patient has no doctor yet. The crisis screen still opens.
  final String? doctorId;

  /// True once the doctor has opened the alert. A new crisis on the same day
  /// is saved with isSeen = false, so the alert shows as new again.
  final bool isSeen;

  /// The same as {checkinId}_crisis, but it also works when the patient taps
  /// the emergency button before checking in.
  String get alertId => '${patientId}_${dateKey}_crisis';
}
