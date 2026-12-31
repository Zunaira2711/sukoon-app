import '../entities/crisis_event.dart';
import '../rules/crisis_phrase_detector.dart';

/// Decides if what a patient entered should open the crisis screen.
///
/// Call this before saving a check-in or a thought record, so that help never
/// waits for the internet.
class CheckForCrisis {
  const CheckForCrisis();

  /// Gives back the reason, or null if there is no sign of a crisis.
  CrisisSource? call({
    bool hasSelfHarmThoughts = false,
    List<String?> texts = const [],
  }) {
    if (hasSelfHarmThoughts) return CrisisSource.selfHarmAnswer;
    if (texts.any(CrisisPhraseDetector.matches)) {
      return CrisisSource.crisisPhrase;
    }
    return null;
  }
}
