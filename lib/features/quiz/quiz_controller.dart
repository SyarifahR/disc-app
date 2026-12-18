import 'package:flutter_riverpod/flutter_riverpod.dart';

class QuizState {
  const QuizState({this.index = 0, this.answers = const {}});

  final int index;
  final Map<int, int> answers;

  int? answerFor(int questionId) => answers[questionId];

  QuizState copyWith({int? index, Map<int, int>? answers}) {
    return QuizState(
      index: index ?? this.index,
      answers: answers ?? this.answers,
    );
  }
}

class QuizController extends Notifier<QuizState> {
  @override
  QuizState build() => const QuizState();

  void answer(int questionId, int value) {
    state = state.copyWith(answers: {...state.answers, questionId: value});
  }

  void next(int questionCount) {
    if (state.index < questionCount - 1) {
      state = state.copyWith(index: state.index + 1);
    }
  }

  void back() {
    if (state.index > 0) {
      state = state.copyWith(index: state.index - 1);
    }
  }
}

final quizControllerProvider =
    NotifierProvider.autoDispose<QuizController, QuizState>(QuizController.new);
