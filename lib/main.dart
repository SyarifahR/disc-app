import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/quiz/intro_screen.dart';

void main() {
  runApp(const ProviderScope(child: DiscApp()));
}

class DiscApp extends StatelessWidget {
  const DiscApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DISC Personality',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const IntroScreen(),
    );
  }
}
