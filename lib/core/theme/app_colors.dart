import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryDark = Color(0xFF3730A3);
  static const Color primaryLight = Color(0xFFEEF2FF);
  static const Color gradientStart = Color(0xFF4F46E5);
  static const Color gradientEnd = Color(0xFF7C3AED);

  static const Color accent = Color(0xFFEC4899);

  static const Color typeD = Color(0xFFE11D48);
  static const Color typeI = Color(0xFFF59E0B);
  static const Color typeS = Color(0xFF10B981);
  static const Color typeC = Color(0xFF3B82F6);

  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF0EA5E9);

  static const Color background = Color(0xFFF5F6FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFEEF0F6);
  static const Color border = Color(0xFFE5E7EB);
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color shadow = Color(0x141F2937);

  static const double softTintOpacity = 0.15;
  static const double subtitleOnPrimaryOpacity = 0.8;

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );
}
