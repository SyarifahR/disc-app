import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/quiz_content.dart';

class QuestionRepository {
  const QuestionRepository();

  static const String assetPath = 'assets/questions.json';

  Future<QuizContent> load() async {
    final raw = await rootBundle.loadString(assetPath);
    return QuizContent.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}

final questionRepositoryProvider = Provider<QuestionRepository>(
  (ref) => const QuestionRepository(),
);

final quizContentProvider = FutureProvider<QuizContent>(
  (ref) => ref.watch(questionRepositoryProvider).load(),
);
