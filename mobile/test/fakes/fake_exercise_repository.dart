import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/exercises/domain/entities/assignment.dart';
import 'package:sukoon/features/exercises/domain/entities/exercise.dart';
import 'package:sukoon/features/exercises/domain/entities/exercise_log.dart';
import 'package:sukoon/features/exercises/domain/entities/thought_record.dart';
import 'package:sukoon/features/exercises/domain/repositories/exercise_repository.dart';

/// A pretend ExerciseRepository that keeps everything in memory.
class FakeExerciseRepository implements ExerciseRepository {
  final library = <String, Exercise>{};
  final assignments = <Assignment>[];
  final logs = <ExerciseLog>[];
  final thoughtRecords = <ThoughtRecord>[];
  var _lastId = 0;

  @override
  Stream<List<Exercise>> watchLibrary() =>
      Stream.value(library.values.toList());

  @override
  Future<Result<Exercise?>> getExercise(String exerciseId) async =>
      Ok(library[exerciseId]);

  @override
  String newId() => 'id${++_lastId}';

  @override
  Future<Result<void>> saveAssignment(Assignment assignment) async {
    assignments.add(assignment);
    return const Ok(null);
  }

  @override
  Stream<List<Assignment>> watchAssignments(String patientId) => Stream.value([
        for (final assignment in assignments)
          if (assignment.patientId == patientId && assignment.isActive)
            assignment,
      ]);

  @override
  Future<Result<void>> saveLog(ExerciseLog log) async {
    logs.add(log);
    return const Ok(null);
  }

  @override
  Future<Result<void>> saveThoughtRecord(ThoughtRecord record) async {
    thoughtRecords.add(record);
    return const Ok(null);
  }
}
