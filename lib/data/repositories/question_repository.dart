import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/quiz_content.dart';
import '../models/test_kind.dart';

class QuestionRepository {
  const QuestionRepository();

  Future<QuizContent> load(TestKind kind) async {
    final raw = await rootBundle.loadString(kind.assetPath);
    return QuizContent.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}

final questionRepositoryProvider = Provider<QuestionRepository>(
  (ref) => const QuestionRepository(),
);

final quizContentProvider = FutureProvider.family<QuizContent, TestKind>(
  (ref, kind) => ref.watch(questionRepositoryProvider).load(kind),
);
