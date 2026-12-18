import 'package:flutter_test/flutter_test.dart';

import 'package:disc_app/data/models/disc_scores.dart';
import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/quiz_content.dart';

void main() {
  const questions = [
    Question(id: 1, type: DiscType.d, text: 'd1'),
    Question(id: 2, type: DiscType.d, text: 'd2'),
    Question(id: 3, type: DiscType.i, text: 'i1'),
    Question(id: 4, type: DiscType.s, text: 's1'),
    Question(id: 5, type: DiscType.c, text: 'c1'),
  ];

  test('adds answers per DISC type', () {
    final scores = DiscScores.fromAnswers(questions, {
      1: 5,
      2: 4,
      3: 2,
      4: 3,
      5: 1,
    });

    expect(scores[DiscType.d], 9);
    expect(scores[DiscType.i], 2);
    expect(scores[DiscType.s], 3);
    expect(scores[DiscType.c], 1);
    expect(scores.highest, [DiscType.d]);
  });

  test('ignores unanswered questions', () {
    final scores = DiscScores.fromAnswers(questions, {3: 4});

    expect(scores[DiscType.d], 0);
    expect(scores[DiscType.i], 4);
  });

  test('returns every type that shares the top score', () {
    final scores = DiscScores.fromAnswers(questions, {1: 3, 3: 3, 4: 1, 5: 2});

    expect(scores.highest, [DiscType.d, DiscType.i]);
  });
}
