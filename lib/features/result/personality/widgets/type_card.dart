import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../type_profiles.dart';

class TypeCard extends StatelessWidget {
  const TypeCard({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final profile = TypeProfiles.forCode(code);
    const onFill = AppColors.textOnPrimary;
    final subtle = onFill.withValues(alpha: AppColors.subtitleOnPrimaryOpacity);

    return AppCard(
      color: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: onFill.withValues(alpha: AppColors.softTintOpacity),
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                child: Text(
                  code,
                  style: AppTextStyles.display.copyWith(
                    color: onFill,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your type',
                      style: AppTextStyles.caption.copyWith(color: subtle),
                    ),
                    Text(
                      profile.title,
                      style: AppTextStyles.h2.copyWith(color: onFill),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            profile.description,
            style: AppTextStyles.bodySmall.copyWith(color: onFill),
          ),
        ],
      ),
    );
  }
}
