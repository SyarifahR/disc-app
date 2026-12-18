import 'quiz_content.dart';

enum TypeDimension {
  energy(
    first: 'E',
    second: 'I',
    firstLabel: 'Extraversion',
    secondLabel: 'Introversion',
    question: 'Where you get your energy',
  ),
  information(
    first: 'S',
    second: 'N',
    firstLabel: 'Sensing',
    secondLabel: 'Intuition',
    question: 'How you take in information',
  ),
  decisions(
    first: 'T',
    second: 'F',
    firstLabel: 'Thinking',
    secondLabel: 'Feeling',
    question: 'How you make decisions',
  ),
  structure(
    first: 'J',
    second: 'P',
    firstLabel: 'Judging',
    secondLabel: 'Perceiving',
    question: 'How you organise your work',
  );

  const TypeDimension({
    required this.first,
    required this.second,
    required this.firstLabel,
    required this.secondLabel,
    required this.question,
  });

  final String first;
  final String second;
  final String firstLabel;
  final String secondLabel;
  final String question;

  String labelFor(String letter) => letter == first ? firstLabel : secondLabel;

  static TypeDimension forLetter(String letter) {
    for (final dimension in values) {
      if (dimension.first == letter || dimension.second == letter) {
        return dimension;
      }
    }
    throw FormatException('Unknown type letter: $letter');
  }
}

enum PreferenceStrength {
  even('Even'),
  slight('Slight'),
  moderate('Moderate'),
  clear('Clear');

  const PreferenceStrength(this.label);

  final String label;
}

class PersonalityScores {
  const PersonalityScores({required this.net, required this.range});

  factory PersonalityScores.fromAnswers(
    List<Question> questions,
    Map<int, int> answers,
    AnswerScale scale,
  ) {
    final net = {for (final d in TypeDimension.values) d: 0};
    final range = {for (final d in TypeDimension.values) d: 0};
    final span = scale.max - scale.min;
    for (final question in questions) {
      final dimension = TypeDimension.forLetter(question.key);
      range[dimension] = range[dimension]! + span;
      final answer = answers[question.id];
      if (answer == null) continue;
      final lean = 2 * answer - scale.min - scale.max;
      final sign = question.key == dimension.first ? 1 : -1;
      net[dimension] = net[dimension]! + sign * lean;
    }
    return PersonalityScores(net: net, range: range);
  }

  final Map<TypeDimension, int> net;
  final Map<TypeDimension, int> range;

  int percentFirst(TypeDimension dimension) {
    final max = range[dimension] ?? 0;
    if (max == 0) return 50;
    return ((net[dimension]! + max) / (2 * max) * 100).round();
  }

  int percentFor(TypeDimension dimension, String letter) {
    final first = percentFirst(dimension);
    return letter == dimension.first ? first : 100 - first;
  }

  String letterFor(TypeDimension dimension) =>
      (net[dimension] ?? 0) >= 0 ? dimension.first : dimension.second;

  String get code => TypeDimension.values.map(letterFor).join();

  PreferenceStrength strengthFor(TypeDimension dimension) {
    final lead = (percentFirst(dimension) - 50).abs();
    if (lead == 0) return PreferenceStrength.even;
    if (lead <= 10) return PreferenceStrength.slight;
    if (lead <= 25) return PreferenceStrength.moderate;
    return PreferenceStrength.clear;
  }

  bool get hasCloseCall => TypeDimension.values.any(
    (d) => strengthFor(d).index <= PreferenceStrength.slight.index,
  );
}
