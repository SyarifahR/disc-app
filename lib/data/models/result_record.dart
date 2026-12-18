import 'disc_scores.dart';
import 'disc_type.dart';
import 'personality_scores.dart';
import 'test_kind.dart';

class ResultRecord {
  const ResultRecord._({
    required this.name,
    required this.kind,
    required this.createdAt,
    required this.dominantType,
    this.id,
    this.discScores,
    this.maxScore,
    this.percents,
  });

  factory ResultRecord.disc({
    required String name,
    required DiscScores scores,
    required int maxScore,
    DateTime? createdAt,
  }) {
    return ResultRecord._(
      name: name,
      kind: TestKind.disc,
      createdAt: createdAt ?? DateTime.now(),
      dominantType: scores.profile.code,
      discScores: scores,
      maxScore: maxScore,
    );
  }

  factory ResultRecord.personality({
    required String name,
    required PersonalityScores scores,
    DateTime? createdAt,
  }) {
    return ResultRecord._(
      name: name,
      kind: TestKind.personality,
      createdAt: createdAt ?? DateTime.now(),
      dominantType: scores.code,
      percents: {
        for (final d in TypeDimension.values) d: scores.percentFirst(d),
      },
    );
  }

  factory ResultRecord.fromJson(Map<String, dynamic> json) {
    final kind = TestKind.values.byName(json['test_type'] as String);
    final common = (
      id: json['id'] as String?,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
      dominantType: json['dominant_type'] as String,
    );
    return switch (kind) {
      TestKind.disc => ResultRecord._(
        id: common.id,
        name: common.name,
        kind: kind,
        createdAt: common.createdAt,
        dominantType: common.dominantType,
        discScores: DiscScores({
          for (final type in DiscType.values)
            type: json['score_${type.letter.toLowerCase()}'] as int,
        }),
        maxScore: json['max_score'] as int,
      ),
      TestKind.personality => ResultRecord._(
        id: common.id,
        name: common.name,
        kind: kind,
        createdAt: common.createdAt,
        dominantType: common.dominantType,
        percents: {
          for (final d in TypeDimension.values)
            d: json['pct_${d.first.toLowerCase()}'] as int,
        },
      ),
    };
  }

  final String? id;
  final String name;
  final TestKind kind;
  final DateTime createdAt;
  final String dominantType;
  final DiscScores? discScores;
  final int? maxScore;
  final Map<TypeDimension, int>? percents;

  PersonalityScores? get personalityScores {
    final values = percents;
    if (values == null) return null;
    return PersonalityScores(
      net: {for (final e in values.entries) e.key: e.value * 2 - 100},
      range: {for (final d in values.keys) d: 100},
    );
  }

  ResultRecord withId(String newId) => ResultRecord._(
    id: newId,
    name: name,
    kind: kind,
    createdAt: createdAt,
    dominantType: dominantType,
    discScores: discScores,
    maxScore: maxScore,
    percents: percents,
  );

  Map<String, dynamic> toInsertJson() => {
    'name': name,
    'test_type': kind.name,
    'dominant_type': dominantType,
    if (discScores case final scores?) ...{
      for (final type in DiscType.values)
        'score_${type.letter.toLowerCase()}': scores[type],
      'max_score': maxScore,
    },
    if (percents case final values?) ...{
      for (final e in values.entries)
        'pct_${e.key.first.toLowerCase()}': e.value,
    },
  };

  Map<String, dynamic> toJson() => {
    ...toInsertJson(),
    'id': id,
    'created_at': createdAt.toUtc().toIso8601String(),
  };
}
