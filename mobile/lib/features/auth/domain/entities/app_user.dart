/// The two kinds of people who use Sukoon.
enum UserRole { patient, doctor }

/// Someone who has signed in. Saved in Firestore at users/{id}.
class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;

  bool get isPatient => role == UserRole.patient;
  bool get isDoctor => role == UserRole.doctor;
}
