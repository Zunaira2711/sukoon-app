import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Architecture test (proposal §6.8 and §7.3).
///
/// Every file inside `lib/features/<feature>/domain/` must be plain Dart./// If any of them imports Flutter, Firebase or Riverpod, this test fails
/// and lists the file and the line, so the mistake is caught immediately.
void main() {
    const forbiddenImports = [
    'package:flutter/',
    'package:material_ui',
    'package:cupertino_ui',
    'package:flutter_riverpod',
    'package:riverpod',
    'package:cloud_firestore',
    'package:firebase_',
  ];

  test('domain layer imports no Flutter, Firebase or Riverpod', () {
    final featuresFolder = Directory('lib/features');
    expect(featuresFolder.existsSync(), isTrue, reason: 'lib/features is missing');

    final problems = <String>[];

    for (final entity in featuresFolder.listSync(recursive: true)) {
      // Only look at Dart files that are inside a "domain" folder.
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (!entity.uri.pathSegments.contains('domain')) continue;

      for (final line in entity.readAsLinesSync()) {
        final trimmed = line.trim();
        if (!trimmed.startsWith('import ')) continue;
        if (forbiddenImports.any(trimmed.contains)) {
          problems.add('${entity.path}: $trimmed');
        }
      }
    }

    expect(problems, isEmpty, reason: 'Domain files must stay pure Dart:\n${problems.join('\n')}');
  });
}