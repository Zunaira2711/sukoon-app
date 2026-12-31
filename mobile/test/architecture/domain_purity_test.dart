import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Architecture test (proposal 6.8 and 7.3).
///
/// Every file inside lib/features/{feature}/domain/ must be plain Dart. If one
/// of them imports Flutter, Firebase or Riverpod, this test fails and lists
/// the file and the line.
void main() {
  const banned = [
    'package:flutter/',
    'package:material_ui',
    'package:cupertino_ui',
    'package:flutter_riverpod',
    'package:riverpod',
    'package:cloud_firestore',
    'package:firebase_',

    // Our own files that use Flutter or Firebase. Importing one of these
    // would bring them in through the back door.
    'core/providers.dart',
    'core/config/',
    'core/widgets/',
    '/data/',
    '/presentation/',
    '/app/',
  ];

  test('domain layer imports no Flutter, Firebase or Riverpod', () {
    final domainFiles = Directory('lib/features')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) => file.uri.pathSegments.contains('domain'))
        .toList();

    // Without this, the test would pass even if it found no files to check.
    expect(domainFiles, isNotEmpty, reason: 'No domain files were found');

    final problems = <String>[];
    for (final file in domainFiles) {
      for (final line in file.readAsLinesSync()) {
        final code = line.trim();
        final bringsInCode =
            code.startsWith('import ') || code.startsWith('export ');
        if (bringsInCode && banned.any(code.contains)) {
          problems.add('${file.path}: $code');
        }
      }
    }

    expect(problems, isEmpty,
        reason: 'Domain files must stay pure Dart:\n${problems.join('\n')}');
  });
}
