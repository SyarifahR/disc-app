import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:material_ui/material_ui.dart';

import 'package:disc_app/core/constants/app_strings.dart';
import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/data/models/quiz_content.dart';
import 'package:disc_app/data/models/test_kind.dart';
import 'package:disc_app/data/repositories/preferences.dart';
import 'package:disc_app/data/repositories/question_repository.dart';
import 'package:disc_app/features/result/personality/type_profiles.dart';
import 'package:disc_app/features/result/style_profiles.dart';
import 'package:disc_app/main.dart';

QuizContent loadFile(TestKind kind) => QuizContent.fromJson(
  jsonDecode(File(kind.assetPath).readAsStringSync()) as Map<String, dynamic>,
);

class FileQuestionRepository extends QuestionRepository {
  const FileQuestionRepository();

  @override
  Future<QuizContent> load(TestKind kind) async => loadFile(kind);
}

void main() {
  final disc = loadFile(TestKind.disc);
  final personality = loadFile(TestKind.personality);

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    Map<String, Object> prefs = const {'user_name': 'Aisyah'},
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(prefs);
    final instance = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(instance),
          questionRepositoryProvider.overrideWithValue(
            const FileQuestionRepository(),
          ),
        ],
        child: const DiscApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openQuiz(WidgetTester tester, TestKind kind) async {
    await tester.tap(find.bySemanticsLabel('Open ${kind.title}'));
    await tester.pumpAndSettle();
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

  Future<void> answerAll(
    WidgetTester tester,
    QuizContent content,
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

  testWidgets('Home lists both quizzes', (tester) async {
    await pumpApp(tester);

    expect(find.text('Know yourself at work'), findsOneWidget);
    expect(find.text('DISC work style'), findsOneWidget);
    expect(find.text('Personality type'), findsOneWidget);
    expect(find.text(AppStrings.selfReflectionNote), findsOneWidget);
  });

  testWidgets('DISC intro shows the four styles', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.bySemanticsLabel('Open DISC work style'));
    await tester.pumpAndSettle();

    expect(find.text('Discover your work style'), findsOneWidget);
    expect(find.text('What is DISC?'), findsOneWidget);
    expect(find.text('Dominance'), findsOneWidget);
    expect(find.text('Conscientiousness'), findsOneWidget);
  });

  testWidgets('Personality intro shows the four pairs', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.bySemanticsLabel('Open Personality type'));
    await tester.pumpAndSettle();

    expect(find.text('Find your personality type'), findsOneWidget);
    expect(find.text('Extraversion'), findsOneWidget);
    expect(find.text('Perceiving'), findsOneWidget);
  });

  testWidgets('Quiz needs an answer before Next and keeps answers on Back', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester, TestKind.disc);

    expect(find.text('DISC quiz'), findsOneWidget);
    expect(find.text('Question 1 of 24'), findsOneWidget);
    expect(find.text(disc.questions.first.text), findsOneWidget);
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

  testWidgets('Finishing DISC shows the main style, saves and goes home', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester, TestKind.disc);
    await answerAll(
      tester,
      disc,
      (q) => q.key == 'S' ? 'Very much like me' : 'A little like me',
    );

    expect(find.text('Your DISC result'), findsOneWidget);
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
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Know yourself at work'), findsOneWidget);
  });

  testWidgets('Equal DISC answers show a balanced result and Retake restarts', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester, TestKind.disc);
    await answerAll(tester, disc, (_) => 'Very much like me');

    expect(find.text('A balanced mix'), findsOneWidget);

    await tester.tap(find.text('Retake'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 24'), findsOneWidget);
    expect(onPressedOf(tester, 'Next'), isNull);
  });

  testWidgets('Finishing the personality quiz shows the type', (tester) async {
    await pumpApp(tester);
    await openQuiz(tester, TestKind.personality);
    expect(find.text('Personality type quiz'), findsOneWidget);

    const leanTo = {'I', 'N', 'F', 'J'};
    await answerAll(
      tester,
      personality,
      (q) => leanTo.contains(q.key) ? 'Very much like me' : 'Not like me',
    );

    expect(find.text('Your personality type'), findsOneWidget);
    expect(find.text('INFJ'), findsOneWidget);
    expect(find.text(TypeProfiles.forCode('INFJ').title), findsOneWidget);
    expect(find.text('Clear'), findsNWidgets(4));
    expect(find.textContaining('could change'), findsNothing);

    await tester.tap(find.byTooltip('Save as image'));
    await tester.pumpAndSettle();
    expect(find.text('My personality type'), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Know yourself at work'), findsOneWidget);
  });

  testWidgets('Middle personality answers warn that letters may change', (
    tester,
  ) async {
    await pumpApp(tester);
    await openQuiz(tester, TestKind.personality);
    await answerAll(tester, personality, (_) => 'Somewhat like me');

    expect(find.text('ESTJ'), findsOneWidget);
    expect(find.text('Even'), findsNWidgets(4));
    expect(find.textContaining('could change'), findsOneWidget);
  });

  testWidgets('Leaving after answering asks for confirmation', (tester) async {
    await pumpApp(tester);
    await openQuiz(tester, TestKind.disc);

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

  testWidgets('A quiz cannot start without a name, and the name is kept', (
    tester,
  ) async {
    await pumpApp(tester, prefs: const {});

    await tester.tap(find.bySemanticsLabel('Open DISC work style'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter your name to start a quiz.'),
      findsOneWidget,
    );
    expect(find.text('What is DISC?'), findsNothing);

    await tester.enterText(find.byType(TextField), '  Nur   Aisyah ');
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name to start a quiz.'), findsNothing);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('user_name'), 'Nur Aisyah');

    await tester.tap(find.bySemanticsLabel('Open DISC work style'));
    await tester.pumpAndSettle();
    expect(find.text('What is DISC?'), findsOneWidget);
  });

  testWidgets('A saved name is filled in on Home', (tester) async {
    await pumpApp(tester);

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, 'Aisyah');
  });

  testWidgets('History is empty before any quiz', (tester) async {
    await pumpApp(tester);
    await tester.ensureVisible(find.text('View past results'));
    await tester.tap(find.text('View past results'));
    await tester.pumpAndSettle();

    expect(find.text('Your past results'), findsOneWidget);
    expect(find.text('No results yet'), findsOneWidget);
  });

  testWidgets('Finished quizzes appear in History with name and type', (
    tester,
  ) async {
    await pumpApp(tester);

    await openQuiz(tester, TestKind.disc);
    await answerAll(
      tester,
      disc,
      (q) => q.key == 'S' ? 'Very much like me' : 'A little like me',
    );
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    const leanTo = {'I', 'N', 'F', 'J'};
    await openQuiz(tester, TestKind.personality);
    await answerAll(
      tester,
      personality,
      (q) => leanTo.contains(q.key) ? 'Very much like me' : 'Not like me',
    );
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('View past results'));
    await tester.tap(find.text('View past results'));
    await tester.pumpAndSettle();

    expect(find.text('Aisyah'), findsNWidgets(2));
    expect(find.text('DISC work style · Steadiness'), findsOneWidget);
    final infjTitle = TypeProfiles.forCode('INFJ').title;
    expect(find.text('Personality type · $infjTitle'), findsOneWidget);

    final personalityTop = tester.getTopLeft(
      find.text('Personality type · $infjTitle'),
    );
    final discTop = tester.getTopLeft(
      find.text('DISC work style · Steadiness'),
    );
    expect(personalityTop.dy, lessThan(discTop.dy));

    await tester.tap(find.text('DISC work style · Steadiness'));
    await tester.pumpAndSettle();
    expect(find.text('Your DISC result'), findsOneWidget);
    expect(find.textContaining('Aisyah · '), findsOneWidget);
    expect(find.text('Retake'), findsNothing);

    await tester.tap(find.text('Back to history'));
    await tester.pumpAndSettle();
    expect(find.text('Your past results'), findsOneWidget);
  });

  testWidgets('A result can be deleted from History after confirming', (
    tester,
  ) async {
    await pumpApp(tester);

    await openQuiz(tester, TestKind.disc);
    await answerAll(tester, disc, (_) => 'Somewhat like me');
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('View past results'));
    await tester.tap(find.text('View past results'));
    await tester.pumpAndSettle();
    expect(find.text('Aisyah'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete result'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this result?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Aisyah'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete result'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Result deleted.'), findsOneWidget);
    expect(find.text('No results yet'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString('local_results')!), isEmpty);
  });

  testWidgets('home shows the copyright line', (tester) async {
    await pumpApp(tester);
    expect(
      find.text('© 2026 Syarifah Radzi. All rights reserved.'),
      findsOneWidget,
    );
  });
}
