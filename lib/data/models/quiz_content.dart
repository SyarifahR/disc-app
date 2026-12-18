import 'disc_type.dart';

class Question {
  const Question({required this.id, required this.type, required this.text});

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as int,
      type: DiscType.fromLetter(json['type'] as String),
      text: json['text'] as String,
    );
  }

  final int id;
  final DiscType type;
  final String text;
}

class AnswerScale {
  const AnswerScale({
    required this.min,
    required this.max,
    required this.labels,
  });

  factory AnswerScale.fromJson(Map<String, dynamic> json) {
    final scale = AnswerScale(
      min: json['min'] as int,
      max: json['max'] as int,
      labels: List<String>.from(json['labels'] as List),
    );
    if (scale.labels.length != scale.max - scale.min + 1) {
      throw const FormatException('Scale labels do not match min and max.');
    }
    return scale;
  }

  final int min;
  final int max;
  final List<String> labels;

  List<int> get values => [for (var v = min; v <= max; v++) v];

  String labelFor(int value) => labels[value - min];
}

class QuizContent {
  const QuizContent({
    required this.prompt,
    required this.scale,
    required this.questions,
  });

  factory QuizContent.fromJson(Map<String, dynamic> json) {
    return QuizContent(
      prompt: json['prompt'] as String,
      scale: AnswerScale.fromJson(json['scale'] as Map<String, dynamic>),
      questions: [
        for (final item in json['questions'] as List)
          Question.fromJson(item as Map<String, dynamic>),
      ],
    );
  }

  final String prompt;
  final AnswerScale scale;
  final List<Question> questions;
}
