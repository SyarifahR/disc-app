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
import '../../data/models/result_record.dart';
import '../../data/models/test_kind.dart';
import 'style_profiles.dart';
import 'widgets/main_style_card.dart';
import 'widgets/result_actions.dart';
import 'widgets/result_share_card.dart';
import 'widgets/save_result_sheet.dart';
import 'widgets/score_chart.dart';
import 'widgets/tips_card.dart';

class DiscResultScreen extends StatelessWidget {
  const DiscResultScreen({
    super.key,
    required this.record,
    this.questionCount,
    this.fromHistory = false,
  });

  final ResultRecord record;
  final int? questionCount;
  final bool fromHistory;

  @override
  Widget build(BuildContext context) {
    final scores = record.discScores!;
    final maxScore = record.maxScore!;
    final profile = scores.profile;
    final style = StyleProfiles.forProfile(profile);

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            icon: Symbols.insights_rounded,
            title: 'Your DISC result',
            subtitle: resultSubtitle(
              name: record.name,
              createdAt: record.createdAt,
              fromHistory: fromHistory,
              questionCount: questionCount,
            ),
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
      bottomNavigationBar: ResultActions(
        kind: TestKind.disc,
        fromHistory: fromHistory,
        onSave: () => showSaveResultSheet(
          context,
          date: record.createdAt,
          cardBuilder: (date) => ResultShareCard(
            scores: scores,
            maxScore: maxScore,
            date: date,
            name: record.name,
          ),
        ),
      ),
    );
  }
}
