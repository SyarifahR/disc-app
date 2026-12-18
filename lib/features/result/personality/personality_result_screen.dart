import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/accent_card.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../core/widgets/info_note.dart';
import '../../../data/models/personality_scores.dart';
import '../../../data/models/test_kind.dart';
import '../../quiz/quiz_screen.dart';
import '../widgets/save_result_sheet.dart';
import '../widgets/tips_card.dart';
import 'type_profiles.dart';
import 'widgets/personality_share_card.dart';
import 'widgets/preference_bars.dart';
import 'widgets/type_card.dart';

class PersonalityResultScreen extends StatelessWidget {
  const PersonalityResultScreen({
    super.key,
    required this.scores,
    required this.questionCount,
  });

  final PersonalityScores scores;
  final int questionCount;

  @override
  Widget build(BuildContext context) {
    final code = scores.code;
    final profile = TypeProfiles.forCode(code);
    final secondary = AppTextStyles.bodySmall.copyWith(
      color: AppColors.textSecondary,
    );

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            icon: Symbols.fingerprint_rounded,
            title: 'Your personality type',
            subtitle: 'Based on your answers to all $questionCount questions.',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: ContentWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TypeCard(code: code),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Your preferences', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Each bar shows how far you lean towards one side of '
                      'the pair.',
                      style: secondary,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppCard(child: PreferenceBars(scores: scores)),
                    if (scores.hasCloseCall) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'A slight or even lean means that letter could '
                        'change if you take the quiz again. Read both sides '
                        'and see which fits you best.',
                        style: secondary,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    Text('Work tips', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.md),
                    TipsCard(tips: profile.tips),
                    const SizedBox(height: AppSpacing.cardGap),
                    AccentCard(
                      icon: Symbols.handshake_rounded,
                      title: 'How others can work well with you',
                      text: profile.workingWithYou,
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
                    filePrefix: 'personality-type',
                    cardBuilder: (date) =>
                        PersonalityShareCard(scores: scores, date: date),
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
                      builder: (_) =>
                          const QuizScreen(kind: TestKind.personality),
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
