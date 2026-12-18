import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'app_card.dart';
import 'icon_circle.dart';

class AccentCard extends StatelessWidget {
  const AccentCard({
    super.key,
    required this.title,
    required this.text,
    this.icon,
  });

  final String title;
  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    const onAccent = AppColors.textOnPrimary;

    return AppCard(
      color: AppColors.accent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            IconCircle(
              icon: icon!,
              color: onAccent,
              background: onAccent.withValues(alpha: AppColors.softTintOpacity),
            ),
            const SizedBox(width: AppSpacing.lg),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.h3.copyWith(color: onAccent)),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  text,
                  style: AppTextStyles.bodySmall.copyWith(color: onAccent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
