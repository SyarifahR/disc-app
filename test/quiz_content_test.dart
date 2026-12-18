import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/personality_scores.dart';
import 'package:disc_app/data/models/quiz_content.dart';
import 'package:disc_app/data/models/test_kind.dart';
import 'package:disc_app/features/result/personality/type_profiles.dart';

QuizContent load(TestKind kind) => QuizContent.fromJson(
  jsonDecode(File(kind.assetPath).readAsStringSync()) as Map<String, dynamic>,
);

void main() {
  for (final kind in TestKind.values) {
    group(kind.title, () {
      final content = load(kind);

      test('question ids are unique and run from 1 to 24', () {
        final ids = content.questions.map((q) => q.id).toList()..sort();
        expect(ids, List.generate(24, (i) => i + 1));
      });

      test('question texts are unique', () {
        final texts = content.questions.map((q) => q.text).toSet();
        expect(texts, hasLength(content.questions.length));
      });

      test('scale is 1 to 5 with a label for each value', () {
        expect(content.scale.values, [1, 2, 3, 4, 5]);
        expect(content.scale.labelFor(1), 'Not like me');
        expect(content.scale.labelFor(5), 'Very much like me');
      });
    });
  }

  test('DISC has 6 questions per type', () {
    final content = load(TestKind.disc);
    for (final type in DiscType.values) {
      expect(
        content.questions.where((q) => DiscType.fromLetter(q.key) == type),
        hasLength(6),
        reason: type.label,
      );
    }
  });

  test('personality has 3 questions for each side of every pair', () {
    final content = load(TestKind.personality);
    for (final d in TypeDimension.values) {
      for (final letter in [d.first, d.second]) {
        expect(
          content.questions.where((q) => q.key == letter),
          hasLength(3),
          reason: letter,
        );
      }
    }
  });

  test('every one of the 16 types has a profile with 3 tips', () {
    final codes = <String>[''];
    for (final d in TypeDimension.values) {
      codes.replaceRange(0, codes.length, [
        for (final code in codes) ...['$code${d.first}', '$code${d.second}'],
      ]);
    }
    expect(codes, hasLength(16));
    for (final code in codes) {
      expect(TypeProfiles.forCode(code).tips, hasLength(3), reason: code);
    }
    expect(TypeProfiles.byCode, hasLength(16));
    final titles = TypeProfiles.byCode.values.map((p) => p.title).toSet();
    expect(titles, hasLength(16));
  });

  test('rejects unknown letters', () {
    expect(() => DiscType.fromLetter('X'), throwsFormatException);
    expect(() => TypeDimension.forLetter('X'), throwsFormatException);
  });
}
