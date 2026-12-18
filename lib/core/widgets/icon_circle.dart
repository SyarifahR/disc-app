import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class IconCircle extends StatelessWidget {
  const IconCircle({
    super.key,
    required this.icon,
    this.color = AppColors.primary,
    this.background = AppColors.primaryLight,
    this.iconSize = AppSizes.iconFeature,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: iconSize + AppSpacing.xl,
      height: iconSize + AppSpacing.xl,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}
