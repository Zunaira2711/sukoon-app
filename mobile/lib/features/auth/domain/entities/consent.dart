/// Proof that a user agreed to the consent screen, and when.
/// Saved in Firestore at consents/{userId}.
class Consent {
  const Consent({required this.userId, required this.acceptedAt});

  final String userId;
  final DateTime acceptedAt;
}
