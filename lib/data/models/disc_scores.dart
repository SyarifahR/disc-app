import 'disc_type.dart';
import 'quiz_content.dart';

class DiscProfile {
  const DiscProfile._({this.primary, this.secondary});

  const DiscProfile.balanced() : this._();

  const DiscProfile.single(DiscType type) : this._(primary: type);

  const DiscProfile.blend(DiscType primary, DiscType secondary)
    : this._(primary: primary, secondary: secondary);

  final DiscType? primary;
  final DiscType? secondary;

  bool get isBalanced => primary == null;

  String get code {
    final main = primary;
    if (main == null) return 'Balanced';
    final second = secondary;
    return second == null ? main.letter : '${main.letter}/${second.letter}';
  }
}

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
        final type = DiscType.fromLetter(question.key);
        totals[type] = totals[type]! + answer;
      }
    }
    return DiscScores(totals);
  }

  static const int blendMargin = 2;

  static int maxScoreFor(QuizContent content) {
    var max = 0;
    for (final type in DiscType.values) {
      final count = content.questions
          .where((q) => DiscType.fromLetter(q.key) == type)
          .length;
      if (count * content.scale.max > max) max = count * content.scale.max;
    }
    return max;
  }

  final Map<DiscType, int> values;

  int operator [](DiscType type) => values[type] ?? 0;

  List<DiscType> get ranked {
    final types = [...DiscType.values];
    types.sort((a, b) {
      final byScore = this[b].compareTo(this[a]);
      return byScore != 0 ? byScore : a.index.compareTo(b.index);
    });
    return types;
  }

  List<DiscType> get highest {
    final order = ranked;
    return [
      for (final type in order)
        if (this[type] == this[order.first]) type,
    ];
  }

  DiscProfile get profile {
    final order = ranked;
    final top = this[order.first];
    if (top - this[order.last] <= blendMargin) {
      return const DiscProfile.balanced();
    }
    if (top - this[order[1]] <= blendMargin) {
      return DiscProfile.blend(order[0], order[1]);
    }
    return DiscProfile.single(order.first);
  }
}
