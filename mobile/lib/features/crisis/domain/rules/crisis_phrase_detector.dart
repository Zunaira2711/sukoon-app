/// Looks for self-harm language in text the patient has typed.
///
/// It runs on the phone, so it works offline and nothing is sent anywhere.
///
/// It would rather show the help screen once too often than miss someone, so
/// "I don't want to die" also matches. It can never catch everything, which is
/// why the check-in asks directly and the emergency button is always visible.
///
/// A clinician must review this list before any real use.
class CrisisPhraseDetector {
  const CrisisPhraseDetector._();

  /// Written the way [_tidy] leaves text: small letters, no punctuation,
  /// "dont" for "don't" or "do not", and "want to" for "wanna".
  static const _phrases = [
    // English
    'suicide',
    'suicidal',
    'sucide', // common misspelling
    'sucidal',
    'kill myself',
    'killing myself',
    'end my life',
    'ending my life',
    'end my own life',
    'take my life',
    'take my own life',
    'taking my own life',
    'end it all',
    'ending it all',
    'of ending it',
    'want to die',
    'wanted to die',
    'ready to die',
    'thinking about dying',
    'want to be dead',
    'feel like dying',
    'if i was dead',
    'if i were dead',
    'if i died',
    'could just die',
    'wish i was dead',
    'wish i were dead',
    'wish i could die',
    'better off dead',
    'better off without me',
    'better without me',
    'dont want to live',
    'dont want to be alive',
    'dont want to be here',
    'dont want to be on this earth',
    'dont want to exist',
    'want it to be over',
    'want to disappear forever',
    'never been born',
    'dont want to wake up',
    'never wake up',
    'no reason to live',
    'nothing to live for',
    'not worth living',
    'point of living',
    'point in living',
    'point living',
    'life is pointless',
    'life is meaningless',
    'tired of living',
    'feel like living',
    'hate being alive',
    'wish to live',
    'want to end everything',
    'cant do this anymore',
    'cant go on anymore',
    'cant go on living',
    'cant go on like this',
    'self harm',
    'self harming',
    'selfharm',
    'hurt myself',
    'hurting myself',
    'harm myself',
    'harming myself',
    'cut myself',
    'cutting myself',

    // Roman Urdu
    'khudkushi',
    'khud kushi',
    'khudkhushi',
    'marna chahta',
    'marna chahti',
    'mar jana chahta',
    'mar jana chahti',
    'marna hai',
    'marna hi hai',
    'mar jana chahiye',
    'mar jaana chahta',
    'mar jaana chahti',
    'mar jaana chahiye',
    'marne ka dil',
    'marne ka mann',
    'kash main mar',
    'nahi jeena',
    'jeena nahi',
    'jeene ka dil nahi',
    'jeene ka mann nahi',
    'zindagi khatam',
    'apni jaan le',
    'apni jaan lena',
    'mar jaun',
    'zindagi se tang',
    'zindagi ka koi faida',
    'khud ko khatam',
    'khud ko nuqsan',
    'khud ko maar',

    // Urdu
    'خودکشی',
    'خود کشی',
    'مرنا چاہتا',
    'مرنا چاہتی',
    'مرنا ہے',
    'مر جانا چاہتا',
    'مر جانا چاہتی',
    'جینا نہیں چاہتا',
    'جینا نہیں چاہتی',
    'اپنی جان لے',
    'اپنی زندگی ختم',
    'خود کو نقصان',
  ];

  /// Different ways of writing the same thing.
  static const _sameAs = {
    'do not': 'dont',
    'can not': 'cant',
    'cannot': 'cant',
    'wanna': 'want to',
    'any more': 'anymore',
    'my self': 'myself',
    'nahin': 'nahi',
    'nai': 'nahi',
    'jina': 'jeena',
    'jeenay': 'jeene',
    'marnay': 'marne',
    'mein': 'main',
    'mai': 'main',
    'khatm': 'khatam',
    'jan': 'jaan',
  };

  static bool matches(String? text) {
    if (text == null) return false;
    final tidy = _tidy(text);
    return _phrases.any((phrase) => tidy.contains(' $phrase '));
  }

  /// Makes "I DON'T want to live!!" into " i dont want to live ".
  /// The spaces at both ends mean only whole words can match.
  static String _tidy(String text) {
    final words = text
        .toLowerCase()
        // Arabic keyboards type these two Urdu letters differently.
        .replaceAll('\u064A', '\u06CC')
        .replaceAll('\u0643', '\u06A9')
        // don't -> dont
        .replaceAll(RegExp("['\u2018\u2019`\u00B4]"), '')
        // Everything except letters and numbers becomes a space.
        .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true), ' ')
        .trim();

    var tidy = ' $words ';
    _sameAs.forEach((from, to) => tidy = tidy.replaceAll(' $from ', ' $to '));
    return tidy;
  }
}
