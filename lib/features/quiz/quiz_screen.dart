import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/content_width.dart';
import '../../data/models/disc_scores.dart';
import '../../data/models/personality_scores.dart';
import '../../data/models/quiz_content.dart';
import '../../data/models/result_record.dart';
import '../../data/models/test_kind.dart';
import '../../data/repositories/question_repository.dart';
import '../../data/repositories/user_name.dart';
import '../history/save_result.dart';
import '../result/disc_result_screen.dart';
import '../result/personality/personality_result_screen.dart';
import 'quiz_controller.dart';
import 'widgets/answer_option.dart';

class QuizScreen extends ConsumerWidget {
  const QuizScreen({super.key, required this.kind});

  final TestKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(quizContentProvider(kind));

    return content.when(
      data: (data) => _QuizView(kind: kind, content: data),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'The questions could not be loaded.',
                  style: AppTextStyles.h3,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: () => ref.invalidate(quizContentProvider(kind)),
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizView extends ConsumerWidget {
  const _QuizView({required this.kind, required this.content});

  final TestKind kind;
  final QuizContent content;

  Future<bool> _confirmLeave(BuildContext context) async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Leave the quiz?', style: AppTextStyles.h3),
        content: Text(
          'Your answers so far will not be saved.',
          style: AppTextStyles.bodySmall,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    return leave ?? false;
  }

  void _finish(BuildContext context, WidgetRef ref, QuizState quiz) {
    final questionCount = content.questions.length;
    final saved = ref.read(userNameProvider);
    final name = saved.isEmpty ? 'Guest' : saved;
    final record = switch (kind) {
      TestKind.disc => ResultRecord.disc(
        name: name,
        scores: DiscScores.fromAnswers(content.questions, quiz.answers),
        maxScore: DiscScores.maxScoreFor(content),
      ),
      TestKind.personality => ResultRecord.personality(
        name: name,
        scores: PersonalityScores.fromAnswers(
          content.questions,
          quiz.answers,
          content.scale,
        ),
      ),
    };
    final Widget result = switch (kind) {
      TestKind.disc => DiscResultScreen(
        record: record,
        questionCount: questionCount,
      ),
      TestKind.personality => PersonalityResultScreen(
        record: record,
        questionCount: questionCount,
      ),
    };

    saveResult(
      ProviderScope.containerOf(context, listen: false),
      ScaffoldMessenger.of(context),
      record,
    );
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute<void>(builder: (_) => result));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quiz = ref.watch(quizControllerProvider);
    final controller = ref.read(quizControllerProvider.notifier);
    final total = content.questions.length;
    final question = content.questions[quiz.index];
    final selected = quiz.answerFor(question.id);
    final isLast = quiz.index == total - 1;

    return PopScope(
      canPop: quiz.answers.isEmpty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final navigator = Navigator.of(context);
        if (await _confirmLeave(context)) navigator.pop();
      },
      child: Scaffold(
        body: Column(
          children: [
            _QuizHeader(
              index: quiz.index,
              total: total,
              label: kind.quizLabel,
              onClose: () => Navigator.of(context).maybePop(),
            ),
            _QuestionPanel(
              prompt: content.prompt,
              question: question,
              progress: (quiz.index + 1) / total,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.xs,
                  AppSpacing.screenPadding,
                  AppSpacing.lg,
                ),
                child: ContentWidth(
                  child: Column(
                    children: [
                      for (final value in content.scale.values) ...[
                        if (value != content.scale.min)
                          const SizedBox(height: AppSpacing.sm),
                        AnswerOption(
                          value: value,
                          label: content.scale.labelFor(value),
                          selected: selected == value,
                          onTap: () => controller.answer(question.id, value),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.all(AppSpacing.screenPadding),
          child: ContentWidth(
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: quiz.index > 0 ? controller.back : null,
                    icon: const Icon(Symbols.arrow_back_rounded),
                    label: const Text('Back'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: selected == null
                        ? null
                        : isLast
                        ? () => _finish(context, ref, quiz)
                        : () => controller.next(total),
                    iconAlignment: IconAlignment.end,
                    icon: Icon(
                      isLast
                          ? Symbols.check_rounded
                          : Symbols.arrow_forward_rounded,
                    ),
                    label: Text(isLast ? 'Finish' : 'Next'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizHeader extends StatelessWidget {
  const _QuizHeader({
    required this.index,
    required this.total,
    required this.label,
    required this.onClose,
  });

  final int index;
  final int total;
  final String label;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final subtle = AppColors.textOnPrimary.withValues(
      alpha: AppColors.subtitleOnPrimaryOpacity,
    );

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadius.header),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.sm,
        topInset + AppSpacing.sm,
        AppSpacing.screenPadding,
        AppSpacing.md,
      ),
      child: ContentWidth(
        child: Row(
          children: [
            IconButton(
              onPressed: onClose,
              tooltip: 'Leave quiz',
              icon: const Icon(
                Symbols.close_rounded,
                color: AppColors.textOnPrimary,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.caption.copyWith(color: subtle),
                  ),
                  Text(
                    'Question ${index + 1} of $total',
                    style: AppTextStyles.h3.copyWith(
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '${((index + 1) / total * 100).round()}%',
              style: AppTextStyles.label.copyWith(color: subtle),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionPanel extends StatelessWidget {
  const _QuestionPanel({
    required this.prompt,
    required this.question,
    required this.progress,
  });

  final String prompt;
  final Question question;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.lg,
        AppSpacing.screenPadding,
        AppSpacing.md,
      ),
      child: ContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(end: progress),
              duration: const Duration(milliseconds: 250),
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                color: AppColors.accent,
                semanticsLabel: 'Quiz progress',
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              prompt,
              style: AppTextStyles.label.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topLeft,
                children: [...previous, ?current],
              ),
              child: SizedBox(
                key: ValueKey(question.id),
                width: double.infinity,
                child: Text(question.text, style: AppTextStyles.h2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
