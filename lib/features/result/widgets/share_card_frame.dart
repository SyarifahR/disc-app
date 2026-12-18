import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/icon_circle.dart';
import '../export/result_image.dart';

class ShareCardFrame extends StatelessWidget {
  const ShareCardFrame({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.children,
    this.name,
  });

  static const double width = 360;

  final IconData icon;
  final String title;
  final DateTime date;
  final List<Widget> children;
  final String? name;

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
                  IconCircle(icon: icon, iconSize: AppSizes.iconList),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.h2.copyWith(
                            color: AppColors.textOnPrimary,
                          ),
                        ),
                        Text(
                          name == null
                              ? formatResultDate(date)
                              : '$name · ${formatResultDate(date)}',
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
                  for (final (index, child) in children.indexed) ...[
                    if (index > 0) const SizedBox(height: AppSpacing.md),
                    child,
                  ],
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
