enum InviteCodeStatus { active, used }

/// A single-use code that a doctor gives to one patient.
/// Saved in Firestore at inviteCodes/{code}.
class InviteCode {
  const InviteCode({
    required this.code,
    required this.doctorId,
    required this.status,
    required this.expiresAt,
    this.usedBy,
  });

  final String code;
  final String doctorId;
  final InviteCodeStatus status;
  final DateTime expiresAt;

  /// The ID of the patient who used it. Null until then.
  final String? usedBy;

  bool get isUsed => status == InviteCodeStatus.used;

  /// True from the exact moment of expiresAt onwards.
  bool isExpiredAt(DateTime now) => !now.isBefore(expiresAt);
}
