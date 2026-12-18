import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/quiz_content.dart';

void main() {
  final content = QuizContent.fromJson(
    jsonDecode(File('assets/questions.json').readAsStringSync())
        as Map<String, dynamic>,
  );

  test('has 24 questions with 6 per DISC type', () {
    expect(content.questions, hasLength(24));
    for (final type in DiscType.values) {
      expect(
        content.questions.where((q) => q.type == type),
        hasLength(6),
        reason: type.label,
      );
    }
  });

  test('question ids are unique and run from 1 to 24', () {
    final ids = content.questions.map((q) => q.id).toList()..sort();
    expect(ids, List.generate(24, (i) => i + 1));
  });

  test('scale is 1 to 5 with a label for each value', () {
    expect(content.scale.values, [1, 2, 3, 4, 5]);
    expect(content.scale.labelFor(1), 'Not like me');
    expect(content.scale.labelFor(5), 'Very much like me');
  });

  test('rejects an unknown type letter', () {
    expect(() => DiscType.fromLetter('X'), throwsFormatException);
  });
}
