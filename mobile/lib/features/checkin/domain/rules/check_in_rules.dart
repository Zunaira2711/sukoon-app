import '../../../../core/error/failure.dart';
import '../entities/check_in.dart';

/// What counts as a valid check-in.
class CheckInRules {
  const CheckInRules._();

  static const maxNoteLength = 500;

  /// Gives back the first problem found, or null if the check-in is fine.
  static Failure? validate(CheckIn checkIn) {
    if (checkIn.mood < 1 || checkIn.mood > 5) {
      return const ValidationFailure('Please choose a mood from 1 to 5.');
    }
    if (checkIn.anxiety < 1 || checkIn.anxiety > 5) {
      return const ValidationFailure('Please choose an anxiety level from 1 to 5.');
    }
    if (!(checkIn.sleepHours >= 0 && checkIn.sleepHours <= 24)) {
      return const ValidationFailure('Sleep must be between 0 and 24 hours.');
    }
    if ((checkIn.note?.length ?? 0) > maxNoteLength) {
      return const ValidationFailure('Please keep your note under $maxNoteLength characters.');
    }
    return null;
  }
}
