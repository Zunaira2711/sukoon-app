/// A Failure is a problem the user should hear about, in plain language.
///
/// The data layer turns raw Firebase errors into one of these, and screens
/// just show `failure.message`.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

// ---------- General ----------

/// The phone is offline or Firebase cannot be reached.
class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'No connection. Please check your internet and try again.',
  ]);
}

/// Anything we did not expect.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([
    super.message = 'Something went wrong. Please try again.',
  ]);
}

/// The user typed something invalid, e.g. a mood of 7 or an empty name.
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Sign-in or sign-up problems, e.g. a wrong password.
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

// ---------- Linking a patient to a doctor (RedeemInviteCode) ----------

class InviteCodeNotFound extends Failure {
  const InviteCodeNotFound()
      : super('We could not find that code. Please check it and try again.');
}

class InviteCodeExpired extends Failure {
  const InviteCodeExpired()
      : super('This code has expired. Please ask your doctor for a new one.');
}

class InviteCodeAlreadyUsed extends Failure {
  const InviteCodeAlreadyUsed()
      : super('This code has already been used. Please ask your doctor for a new one.');
}

class DoctorNotVerified extends Failure {
  const DoctorNotVerified()
      : super('This doctor has not been verified yet.');
}

class PatientAlreadyLinked extends Failure {
  const PatientAlreadyLinked()
      : super('You are already connected to a doctor.');
}

// ---------- Daily check-in (SubmitCheckIn) ----------

class CheckInAlreadyExists extends Failure {
  const CheckInAlreadyExists()
      : super('You have already checked in today. See you tomorrow!');
}