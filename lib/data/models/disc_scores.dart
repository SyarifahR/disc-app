import 'disc_type.dart';
import 'quiz_content.dart';

class DiscScores {
  const DiscScores(this.values);

  factory DiscScores.fromAnswers(
    List<Question> questions,
    Map<int, int> answers,
  ) {
    final totals = {for (final type in DiscType.values) type: 0};
    for (final question in questions) {
      final answer = answers[question.id];
      if (answer != null) {
        totals[question.type] = totals[question.type]! + answer;
      }
    }
    return DiscScores(totals);
  }

  final Map<DiscType, int> values;

  int operator [](DiscType type) => values[type] ?? 0;

  List<DiscType> get highest {
    final top = values.values.reduce((a, b) => a > b ? a : b);
    return [
      for (final type in DiscType.values)
        if (this[type] == top) type,
    ];
  }
}
