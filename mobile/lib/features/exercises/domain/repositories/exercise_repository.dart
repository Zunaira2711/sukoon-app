import '../../../../core/result.dart';
import '../entities/assignment.dart';
import '../entities/exercise.dart';
import '../entities/exercise_log.dart';
import '../entities/thought_record.dart';

/// What the app needs for the exercise library and assignments.
abstract interface class ExerciseRepository {
  /// Every exercise in the library, live.
  Stream<List<Exercise>> watchLibrary();

  /// One exercise, or null if it does not exist.
  Future<Result<Exercise?>> getExercise(String exerciseId);

  /// A new unique ID for an assignment, log or thought record.
  String newId();

  Future<Result<void>> saveAssignment(Assignment assignment);

  /// The patient's active assignments, live.
  Stream<List<Assignment>> watchAssignments(String patientId);

  Future<Result<void>> saveLog(ExerciseLog log);

  Future<Result<void>> saveThoughtRecord(ThoughtRecord record);
}
