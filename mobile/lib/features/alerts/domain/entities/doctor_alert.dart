/// The kinds of alert a doctor sees, most urgent first.
/// The dashboard sorts by this order, so don't rearrange it.
enum AlertType { crisis, worseningMood, missedCheckIns }

/// One alert on the doctor's dashboard.
///
/// Crisis alerts come from saved crisis events. The other two are worked out
/// live from the patient's check-ins, so they are never saved.
class DoctorAlert {
  const DoctorAlert({
    required this.type,
    required this.patientId,
    required this.patientName,
    required this.message,
    this.crisisAlertId,
  });

  final AlertType type;
  final String patientId;
  final String patientName;
  final String message;

  /// Used to mark a crisis alert as seen. Null for the other types.
  final String? crisisAlertId;
}
