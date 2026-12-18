import 'package:flutter_test/flutter_test.dart';

import 'package:disc_app/data/models/personality_scores.dart';
import 'package:disc_app/data/models/quiz_content.dart';

void main() {
  const scale = AnswerScale(min: 1, max: 5, labels: ['1', '2', '3', '4', '5']);

  const questions = [
    Question(id: 1, key: 'E', text: 'e1'),
    Question(id: 2, key: 'I', text: 'i1'),
    Question(id: 3, key: 'S', text: 's1'),
    Question(id: 4, key: 'N', text: 'n1'),
    Question(id: 5, key: 'T', text: 't1'),
    Question(id: 6, key: 'F', text: 'f1'),
    Question(id: 7, key: 'J', text: 'j1'),
    Question(id: 8, key: 'P', text: 'p1'),
  ];

  PersonalityScores score(Map<int, int> answers) =>
      PersonalityScores.fromAnswers(questions, answers, scale);

  test('strong answers give a clear four-letter type', () {
    final scores = score({1: 1, 2: 5, 3: 1, 4: 5, 5: 1, 6: 5, 7: 5, 8: 1});

    expect(scores.code, 'INFJ');
    expect(scores.percentFor(TypeDimension.energy, 'I'), 100);
    expect(scores.percentFor(TypeDimension.energy, 'E'), 0);
    expect(
      scores.strengthFor(TypeDimension.structure),
      PreferenceStrength.clear,
    );
    expect(scores.hasCloseCall, isFalse);
  });

  test('reverse-keyed questions pull towards the other letter', () {
    final scores = score({1: 4, 2: 2, 3: 3, 4: 3, 5: 3, 6: 3, 7: 3, 8: 3});

    expect(scores.letterFor(TypeDimension.energy), 'E');
    expect(scores.percentFor(TypeDimension.energy, 'E'), 75);
    expect(
      scores.strengthFor(TypeDimension.energy),
      PreferenceStrength.moderate,
    );
  });

  test('an even split is marked and uses the first letter', () {
    final scores = score({1: 4, 2: 4, 3: 3, 4: 3, 5: 3, 6: 3, 7: 3, 8: 3});

    expect(scores.percentFirst(TypeDimension.energy), 50);
    expect(scores.letterFor(TypeDimension.energy), 'E');
    expect(scores.strengthFor(TypeDimension.energy), PreferenceStrength.even);
    expect(scores.hasCloseCall, isTrue);
    expect(scores.code, 'ESTJ');
  });

  test('a small lead is a slight preference', () {
    final scores = PersonalityScores(
      net: {for (final d in TypeDimension.values) d: -2},
      range: {for (final d in TypeDimension.values) d: 24},
    );

    expect(scores.code, 'INFP');
    expect(scores.percentFor(TypeDimension.decisions, 'F'), 54);
    expect(
      scores.strengthFor(TypeDimension.decisions),
      PreferenceStrength.slight,
    );
  });
}
