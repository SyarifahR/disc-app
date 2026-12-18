import 'package:flutter_test/flutter_test.dart';

import 'package:disc_app/data/models/disc_scores.dart';
import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/personality_scores.dart';
import 'package:disc_app/data/models/result_record.dart';
import 'package:disc_app/data/models/test_kind.dart';
import 'package:disc_app/features/result/export/result_image.dart';

void main() {
  final createdAt = DateTime.utc(2026, 12, 18, 7, 40);

  test('DISC record fills only DISC columns', () {
    final record = ResultRecord.disc(
      name: 'Aisyah',
      scores: const DiscScores({
        DiscType.d: 12,
        DiscType.i: 12,
        DiscType.s: 30,
        DiscType.c: 30,
      }),
      maxScore: 30,
      createdAt: createdAt,
    );

    expect(record.toInsertJson(), {
      'name': 'Aisyah',
      'test_type': 'disc',
      'dominant_type': 'S/C',
      'score_d': 12,
      'score_i': 12,
      'score_s': 30,
      'score_c': 30,
      'max_score': 30,
    });
  });

  test('personality record stores the percent for E, S, T and J', () {
    final scores = PersonalityScores(
      net: {
        TypeDimension.energy: -16,
        TypeDimension.information: 4,
        TypeDimension.decisions: -6,
        TypeDimension.structure: 0,
      },
      range: {for (final d in TypeDimension.values) d: 24},
    );
    final record = ResultRecord.personality(
      name: 'Aisyah',
      scores: scores,
      createdAt: createdAt,
    );

    expect(record.toInsertJson(), {
      'name': 'Aisyah',
      'test_type': 'personality',
      'dominant_type': 'ISFJ',
      'pct_e': 17,
      'pct_s': 58,
      'pct_t': 38,
      'pct_j': 50,
    });
  });

  test('records read back from a database row', () {
    final row = {
      'id': 'abc',
      'name': 'Aisyah',
      'test_type': 'personality',
      'dominant_type': 'ISFJ',
      'pct_e': 17,
      'pct_s': 58,
      'pct_t': 38,
      'pct_j': 50,
      'score_d': null,
      'created_at': '2026-12-18T07:40:00+00:00',
    };
    final record = ResultRecord.fromJson(row);
    final scores = record.personalityScores!;

    expect(record.kind, TestKind.personality);
    expect(record.id, 'abc');
    expect(record.createdAt, createdAt.toLocal());
    expect(scores.code, 'ISFJ');
    expect(scores.percentFor(TypeDimension.energy, 'I'), 83);
    expect(
      scores.strengthFor(TypeDimension.information),
      PreferenceStrength.slight,
    );
    expect(
      scores.strengthFor(TypeDimension.structure),
      PreferenceStrength.even,
    );
  });

  test('DISC round trip keeps scores', () {
    final original = ResultRecord.disc(
      name: 'Aisyah',
      scores: const DiscScores({
        DiscType.d: 28,
        DiscType.i: 12,
        DiscType.s: 10,
        DiscType.c: 14,
      }),
      maxScore: 30,
      createdAt: createdAt,
    ).withId('1');
    final copy = ResultRecord.fromJson(original.toJson());

    expect(copy.discScores![DiscType.d], 28);
    expect(copy.discScores!.profile.code, 'D');
    expect(copy.maxScore, 30);
    expect(copy.createdAt, createdAt.toLocal());
  });

  test('date and time read naturally', () {
    expect(
      formatResultDateTime(DateTime(2026, 12, 18, 15, 5)),
      '18 Dec 2026, 3:05 pm',
    );
    expect(
      formatResultDateTime(DateTime(2026, 12, 18, 0, 30)),
      '18 Dec 2026, 12:30 am',
    );
  });
}
