import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';

class TipsCard extends StatelessWidget {
  const TipsCard({super.key, required this.tips});

  final List<String> tips;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          for (final (index, tip) in tips.indexed) ...[
            if (index > 0) const SizedBox(height: AppSpacing.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Symbols.check_circle_rounded,
                  color: AppColors.primary,
                  fill: 1,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: Text(tip, style: AppTextStyles.bodySmall)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
