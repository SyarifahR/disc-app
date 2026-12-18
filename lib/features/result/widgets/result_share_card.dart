import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/icon_circle.dart';
import '../../../data/models/disc_scores.dart';
import '../export/result_image.dart';
import 'main_style_card.dart';
import 'score_chart.dart';

class ResultShareCard extends StatelessWidget {
  const ResultShareCard({
    super.key,
    required this.scores,
    required this.maxScore,
    required this.date,
  });

  static const double width = 360;
  static const double chartHeight = 150;

  final DiscScores scores;
  final int maxScore;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final subtle = AppColors.textOnPrimary.withValues(
      alpha: AppColors.subtitleOnPrimaryOpacity,
    );

    return SizedBox(
      width: width,
      child: ColoredBox(
        color: AppColors.background,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: AppColors.headerGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(AppRadius.header),
                ),
              ),
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  const IconCircle(
                    icon: Symbols.psychology_rounded,
                    iconSize: AppSizes.iconList,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My DISC work style',
                          style: AppTextStyles.h2.copyWith(
                            color: AppColors.textOnPrimary,
                          ),
                        ),
                        Text(
                          formatResultDate(date),
                          style: AppTextStyles.caption.copyWith(color: subtle),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MainStyleCard(profile: scores.profile),
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    child: ScoreChart(
                      scores: scores,
                      maxScore: maxScore,
                      height: chartHeight,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: Text(
                AppStrings.shortNote,
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
