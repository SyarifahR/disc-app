import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF7C3AED);
  static const Color primaryDark = Color(0xFF5B21B6);
  static const Color primaryLight = Color(0xFFEDE9FE);
  static const Color gradientStart = Color(0xFF5B21B6);
  static const Color gradientEnd = Color(0xFF9333EA);

  static const Color accent = Color(0xFFA21CAF);

  static const Color typeD = Color(0xFFE11D48);
  static const Color typeI = Color(0xFFF59E0B);
  static const Color typeS = Color(0xFF10B981);
  static const Color typeC = Color(0xFF3B82F6);

  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF0EA5E9);

  static const Color background = Color(0xFFF7F5FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF0EBF9);
  static const Color border = Color(0xFFE6E0F2);
  static const Color textPrimary = Color(0xFF1E1A2E);
  static const Color textSecondary = Color(0xFF6B6680);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color shadow = Color(0x142E1065);

  static const double softTintOpacity = 0.15;
  static const double subtitleOnPrimaryOpacity = 0.8;

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );
}
