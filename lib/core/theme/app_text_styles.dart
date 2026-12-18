import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle _barlow(double size, FontWeight weight, double height) {
    return GoogleFonts.barlow(
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: AppColors.textPrimary,
    );
  }

  static final TextStyle display = _barlow(32, FontWeight.w700, 1.2);
  static final TextStyle h1 = _barlow(24, FontWeight.w700, 1.25);
  static final TextStyle h2 = _barlow(20, FontWeight.w600, 1.3);
  static final TextStyle h3 = _barlow(18, FontWeight.w600, 1.3);
  static final TextStyle body = _barlow(16, FontWeight.w400, 1.5);
  static final TextStyle bodySmall = _barlow(14, FontWeight.w400, 1.45);
  static final TextStyle label = _barlow(14, FontWeight.w500, 1.3);
  static final TextStyle caption = _barlow(12, FontWeight.w500, 1.3);
  static final TextStyle button = _barlow(16, FontWeight.w600, 1.2);

  static TextTheme get textTheme => TextTheme(
    displaySmall: display,
    headlineSmall: h1,
    titleLarge: h2,
    titleMedium: h3,
    bodyLarge: body,
    bodyMedium: bodySmall,
    bodySmall: caption.copyWith(color: AppColors.textSecondary),
    labelLarge: button,
    labelMedium: label,
    labelSmall: caption,
  );
}
