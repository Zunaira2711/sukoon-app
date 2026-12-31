import 'package:sukoon/features/crisis/domain/entities/crisis_event.dart';
import 'package:sukoon/features/crisis/domain/repositories/crisis_repository.dart';

/// A pretend CrisisRepository that remembers the alerts it was given.
class FakeCrisisRepository implements CrisisRepository {
  final alerts = <CrisisEvent>[];

  @override
  void saveCrisisAlert(CrisisEvent event) => alerts.add(event);
}
