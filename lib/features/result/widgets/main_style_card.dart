import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/disc_type_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/disc_scores.dart';
import '../style_profiles.dart';

class MainStyleCard extends StatelessWidget {
  const MainStyleCard({super.key, required this.profile});

  final DiscProfile profile;

  @override
  Widget build(BuildContext context) {
    final primary = profile.primary;
    final style = StyleProfiles.forProfile(profile);
    final secondary = profile.secondary;
    final fill = primary?.color ?? AppColors.primary;
    final onFill = primary?.onColor ?? AppColors.textOnPrimary;
    final circleSize = AppSizes.iconFeature + AppSpacing.xl;

    return AppCard(
      color: fill,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: circleSize,
                height: circleSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: onFill.withValues(alpha: AppColors.softTintOpacity),
                ),
                child: primary == null
                    ? Icon(
                        Symbols.balance_rounded,
                        size: AppSizes.iconFeature,
                        color: onFill,
                      )
                    : Text(
                        primary.letter,
                        style: AppTextStyles.display.copyWith(color: onFill),
                      ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      primary == null ? 'Your style' : 'Your main style',
                      style: AppTextStyles.caption.copyWith(
                        color: onFill.withValues(
                          alpha: AppColors.subtitleOnPrimaryOpacity,
                        ),
                      ),
                    ),
                    Text(
                      style.title,
                      style: AppTextStyles.h1.copyWith(color: onFill),
                    ),
                    if (secondary != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs / 2,
                        ),
                        decoration: BoxDecoration(
                          color: secondary.color,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: Border.all(color: onFill),
                        ),
                        child: Text(
                          'with strong ${secondary.label}',
                          style: AppTextStyles.caption.copyWith(
                            color: secondary.onColor,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            style.description,
            style: AppTextStyles.bodySmall.copyWith(color: onFill),
          ),
        ],
      ),
    );
  }
}
