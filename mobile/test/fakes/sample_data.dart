import 'package:sukoon/core/error/failure.dart';
import 'package:sukoon/core/result.dart';
import 'package:sukoon/features/checkin/domain/entities/check_in.dart';
import 'package:sukoon/features/linking/domain/entities/doctor_patient_link.dart';

/// Short ways to make test data, so each test shows only what matters to it.

/// 31 December 2026, 12:00 noon in Pakistan.
final noonOnDec31 = DateTime.utc(2026, 12, 31, 7);

CheckIn sampleCheckIn(
  String dateKey, {
  int mood = 4,
  int anxiety = 2,
  double sleepHours = 7,
}) =>
    CheckIn(
      patientId: 'patient1',
      dateKey: dateKey,
      mood: mood,
      anxiety: anxiety,
      sleepHours: sleepHours,
      hasSelfHarmThoughts: false,
      createdAt: noonOnDec31,
    );

DoctorPatientLink sampleLink({
  String patientId = 'patient1',
  bool isActive = true,
}) =>
    DoctorPatientLink(
      patientId: patientId,
      patientName: 'Patient $patientId',
      doctorId: 'doctor1',
      doctorName: 'Dr Ayesha',
      isActive: isActive,
      linkedAt: DateTime.utc(2026, 12, 1),
    );

/// The Failure inside a Result, or null if it worked.
Failure? failureOf(Result<Object?> result) =>
    result.when(ok: (_) => null, err: (failure) => failure);

/// The value inside a Result. The test fails if there isn't one.
T valueOf<T>(Result<T> result) => result.when(
      ok: (value) => value,
      err: (failure) => throw StateError('Failed: ${failure.message}'),
    );
