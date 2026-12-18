import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'package:disc_app/core/constants/app_strings.dart';
import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/quiz_content.dart';
import 'package:disc_app/features/result/style_profiles.dart';
import 'package:disc_app/data/repositories/question_repository.dart';
import 'package:disc_app/main.dart';

void main() {
  final content = QuizContent.fromJson(
    jsonDecode(File('assets/questions.json').readAsStringSync())
        as Map<String, dynamic>,
  );

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizContentProvider.overrideWith((ref) => Future.value(content)),
        ],
        child: const DiscApp(),
      ),
    );
  }

  Future<void> openQuiz(WidgetTester tester) async {
    await tester.tap(find.text('Start the quiz'));
    await tester.pumpAndSettle();
  }

  VoidCallback? onPressedOf(WidgetTester tester, String label) {
    final button = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text(label),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ),
    );
    return button.onPressed;
  }

  testWidgets('Intro screen shows DISC overview and note', (tester) async {
    await pumpApp(tester);

    expect(find.text('Discover your work style'), findsOneWidget);
    expect(find.text('What is DISC?'), findsOneWidget);
    expect(find.text('Dominance'), findsOneWidget);
    expect(find.text('Conscientiousness'), findsOneWidget);
    expect(find.text(AppStrings.selfReflectionNote), findsOneWidget);
  });

  testWidgets('Quiz needs an answer before Next and keeps answers on Back', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester);

    expect(find.text('Question 1 of 24'), findsOneWidget);
    expect(
      find.text(
        'When a meeting goes in circles, I suggest a decision so we can move on.',
      ),
      findsOneWidget,
    );
    expect(onPressedOf(tester, 'Next'), isNull);
    expect(onPressedOf(tester, 'Back'), isNull);

    await tester.tap(find.text('Mostly like me'));
    await tester.pump();
    expect(onPressedOf(tester, 'Next'), isNotNull);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 24'), findsOneWidget);
    expect(onPressedOf(tester, 'Next'), isNull);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 24'), findsOneWidget);
    expect(onPressedOf(tester, 'Next'), isNotNull);
  });

  Future<void> answerAll(
    WidgetTester tester,
    String Function(Question question) labelFor,
  ) async {
    for (final (index, question) in content.questions.indexed) {
      await tester.tap(find.text(labelFor(question)));
      await tester.pump();
      final isLast = index == content.questions.length - 1;
      await tester.tap(find.text(isLast ? 'Finish' : 'Next'));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('Finishing the quiz shows the main style and tips', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester);
    await answerAll(
      tester,
      (q) => q.type == DiscType.s ? 'Very much like me' : 'A little like me',
    );

    expect(find.text('Your DISC result'), findsOneWidget);
    expect(find.text('Your main style'), findsOneWidget);
    expect(find.text('Steadiness'), findsOneWidget);
    expect(find.textContaining('with strong'), findsNothing);
    expect(
      find.text(StyleProfiles.byType[DiscType.s]!.tips.first),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Save as image'));
    await tester.pumpAndSettle();
    expect(find.text('Save your result'), findsOneWidget);
    expect(find.text('My DISC work style'), findsOneWidget);
    expect(find.text('Share or save'), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(find.text('Save your result'), findsNothing);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Discover your work style'), findsOneWidget);
  });

  testWidgets('Equal answers show a balanced result and Retake restarts', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester);
    await answerAll(tester, (_) => 'Very much like me');

    expect(find.text('A balanced mix'), findsOneWidget);

    await tester.tap(find.text('Retake'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 24'), findsOneWidget);
    expect(onPressedOf(tester, 'Next'), isNull);
  });

  testWidgets('Leaving after answering asks for confirmation', (tester) async {
    await pumpApp(tester);
    await openQuiz(tester);

    await tester.tap(find.text('Somewhat like me'));
    await tester.pump();
    await tester.tap(find.byTooltip('Leave quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Leave the quiz?'), findsOneWidget);

    await tester.tap(find.text('Stay'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 24'), findsOneWidget);

    await tester.tap(find.byTooltip('Leave quiz'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave'));
    await tester.pumpAndSettle();
    expect(find.text('Discover your work style'), findsOneWidget);
  });
}
