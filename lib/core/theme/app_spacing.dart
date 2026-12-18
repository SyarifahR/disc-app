import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const double screenPadding = lg;
  static const double cardGap = md;
  static const double cardPadding = lg;
}

abstract final class AppRadius {
  static const double button = 12;
  static const double input = 12;
  static const double card = 16;
  static const double sheet = 24;
  static const double header = 24;
  static const double pill = 999;
}

abstract final class AppSizes {
  static const double buttonHeight = 52;
  static const double inputHeight = 52;
  static const double minTapTarget = 48;
  static const double borderWidth = 1.5;
  static const double progressHeight = 8;
  static const double iconList = 24;
  static const double iconFeature = 32;
  static const double iconEmptyState = 40;
  static const double maxContentWidth = 600;
}

abstract final class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(color: AppColors.shadow, blurRadius: 16, offset: Offset(0, 4)),
  ];
}
