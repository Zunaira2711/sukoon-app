import '../../../../core/clock.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/result.dart';
import '../../../linking/domain/entities/doctor_patient_link.dart';
import '../entities/assignment.dart';
import '../entities/exercise.dart';
import '../repositories/exercise_repository.dart';

/// A doctor gives one of their patients an exercise from the library.
class AssignExercise {
  const AssignExercise({
    required this._exercises,
    required this._clock,
  });

  final ExerciseRepository _exercises;
  final Clock _clock;

  static const maxTimesPerDay = 5;

  Future<Result<Assignment>> call({
    /// The link proves that this patient belongs to this doctor.
    required DoctorPatientLink link,
    required String exerciseId,
    required int timesPerDay,
    String? note,
  }) async {
    if (!link.isActive) {
      return const Err(ValidationFailure('This patient is no longer linked to you.'));
    }
    if (timesPerDay < 1 || timesPerDay > maxTimesPerDay) {
      return const Err(ValidationFailure('Please choose 1 to $maxTimesPerDay times a day.'));
    }

    final Exercise? exercise;
    switch (await _exercises.getExercise(exerciseId)) {
      case Ok(:final value):
        exercise = value;
      case Err(:final failure):
        return Err(failure);
    }
    if (exercise == null) {
      return const Err(ValidationFailure('This exercise could not be found.'));
    }
    if (!exercise.isApproved) {
      return const Err(ValidationFailure('This exercise has not been approved by a clinician yet.'));
    }

    final trimmedNote = note?.trim() ?? '';
    final assignment = Assignment(
      id: _exercises.newId(),
      patientId: link.patientId,
      doctorId: link.doctorId,
      exerciseId: exercise.id,
      exerciseTitle: exercise.title,
      timesPerDay: timesPerDay,
      assignedAt: _clock.now(),
      note: trimmedNote.isEmpty ? null : trimmedNote,
    );

    return switch (await _exercises.saveAssignment(assignment)) {
      Ok() => Ok(assignment),
      Err(:final failure) => Err(failure),
    };
  }
}
