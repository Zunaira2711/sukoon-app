/// A Failure is a problem the user should hear about, written in plain language.
///
/// The app never shows raw Firebase errors like "permission-denied".
/// The data layer turns them into one of these, and screens just show
/// `failure.message`.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

/// The phone is offline or Firebase cannot be reached.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No connection. Please check your internet and try again.']);
}

/// Anything we did not expect. We still show a calm, friendly message.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong. Please try again.']);
}

/// The user typed something invalid, e.g. a mood of 7 or an empty name.
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Sign-in or sign-up problems, e.g. wrong password or email already used.
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}