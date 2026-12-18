import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/accent_card.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/content_width.dart';
import '../../core/widgets/gradient_header.dart';
import '../../core/widgets/info_note.dart';
import '../../data/models/disc_scores.dart';
import '../../data/models/test_kind.dart';
import '../quiz/quiz_screen.dart';
import 'style_profiles.dart';
import 'widgets/main_style_card.dart';
import 'widgets/result_share_card.dart';
import 'widgets/save_result_sheet.dart';
import 'widgets/score_chart.dart';
import 'widgets/tips_card.dart';

class DiscResultScreen extends StatelessWidget {
  const DiscResultScreen({
    super.key,
    required this.scores,
    required this.maxScore,
    required this.questionCount,
  });

  final DiscScores scores;
  final int maxScore;
  final int questionCount;

  @override
  Widget build(BuildContext context) {
    final profile = scores.profile;
    final style = StyleProfiles.forProfile(profile);

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            icon: Symbols.insights_rounded,
            title: 'Your DISC result',
            subtitle: 'Based on your answers to all $questionCount questions.',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: ContentWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MainStyleCard(profile: profile),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Your scores', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Each style is scored out of $maxScore. A higher score '
                      'means it comes more naturally to you.',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppCard(
                      child: ScoreChart(scores: scores, maxScore: maxScore),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Work tips', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.md),
                    TipsCard(tips: style.tips),
                    const SizedBox(height: AppSpacing.cardGap),
                    AccentCard(
                      icon: Symbols.handshake_rounded,
                      title: 'How others can work well with you',
                      text: style.workingWithYou,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const InfoNote(text: AppStrings.selfReflectionNote),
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
              Tooltip(
                message: 'Save as image',
                child: OutlinedButton(
                  onPressed: () => showSaveResultSheet(
                    context,
                    cardBuilder: (date) => ResultShareCard(
                      scores: scores,
                      maxScore: maxScore,
                      date: date,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size.square(AppSizes.buttonHeight),
                  ),
                  child: const Icon(
                    Symbols.download_rounded,
                    semanticLabel: 'Save as image',
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => const QuizScreen(kind: TestKind.disc),
                    ),
                  ),
                  icon: const Icon(Symbols.refresh_rounded),
                  label: const Text('Retake'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Symbols.check_rounded),
                  label: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
