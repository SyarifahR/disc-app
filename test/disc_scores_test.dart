import 'package:flutter_test/flutter_test.dart';

import 'package:disc_app/data/models/disc_scores.dart';
import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/quiz_content.dart';
import 'package:disc_app/features/result/style_profiles.dart';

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

  DiscScores scoresOf(int d, int i, int s, int c) =>
      DiscScores({DiscType.d: d, DiscType.i: i, DiscType.s: s, DiscType.c: c});

  test('a clear lead gives a single main style', () {
    final profile = scoresOf(20, 15, 26, 18).profile;

    expect(profile.primary, DiscType.s);
    expect(profile.secondary, isNull);
    expect(profile.code, 'S');
  });

  test('top two within 2 points give a blend, highest first', () {
    final profile = scoresOf(12, 15, 24, 26).profile;

    expect(profile.primary, DiscType.c);
    expect(profile.secondary, DiscType.s);
    expect(profile.code, 'C/S');
  });

  test('a 3 point lead is not a blend', () {
    expect(scoresOf(27, 24, 10, 10).profile.code, 'D');
  });

  test('all four within 2 points is balanced', () {
    final profile = scoresOf(20, 22, 21, 20).profile;

    expect(profile.isBalanced, isTrue);
    expect(profile.code, 'Balanced');
  });

  test('every style has three tips', () {
    for (final type in DiscType.values) {
      expect(StyleProfiles.byType[type]!.tips, hasLength(3));
    }
    expect(StyleProfiles.balanced.tips, hasLength(3));
  });

  test('returns every type that shares the top score', () {
    final scores = DiscScores.fromAnswers(questions, {1: 3, 3: 3, 4: 1, 5: 2});

    expect(scores.highest, [DiscType.d, DiscType.i]);
  });
}
