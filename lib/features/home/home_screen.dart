import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/disc_type_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/content_width.dart';
import '../../core/widgets/gradient_header.dart';
import '../../core/widgets/icon_circle.dart';
import '../../core/widgets/info_note.dart';
import '../../data/models/disc_type.dart';
import '../../data/models/personality_scores.dart';
import '../../data/models/test_kind.dart';
import '../quiz/test_intro_screen.dart';
import '../quiz/test_kind_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            icon: Symbols.psychology_alt_rounded,
            title: 'Know yourself at work',
            subtitle:
                'Two short quizzes about how you work, communicate and '
                'recharge.',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: ContentWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Choose a quiz', style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.md),
                    for (final kind in TestKind.values) ...[
                      _TestCard(kind: kind),
                      const SizedBox(height: AppSpacing.cardGap),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    const InfoNote(text: AppStrings.selfReflectionNote),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TestCard extends StatelessWidget {
  const _TestCard({required this.kind});

  final TestKind kind;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);

    return Semantics(
      button: true,
      label: 'Open ${kind.title}',
      excludeSemantics: true,
      child: AppCard(
        padding: EdgeInsets.zero,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TestIntroScreen(kind: kind),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.cardPadding),
              child: Row(
                children: [
                  IconCircle(icon: kind.icon, iconSize: AppSizes.iconList),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(kind.title, style: AppTextStyles.h3),
                        const SizedBox(height: AppSpacing.xs / 2),
                        Text(
                          kind.summary,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _LetterRow(kind: kind),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Icon(
                    Symbols.chevron_right_rounded,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LetterRow extends StatelessWidget {
  const _LetterRow({required this.kind});

  final TestKind kind;

  @override
  Widget build(BuildContext context) {
    final chips = switch (kind) {
      TestKind.disc => [
        for (final type in DiscType.values)
          _Chip(text: type.letter, color: type.color, onColor: type.onColor),
      ],
      TestKind.personality => [
        for (final d in TypeDimension.values)
          _Chip(
            text: '${d.first}/${d.second}',
            color: AppColors.primaryLight,
            onColor: AppColors.primaryDark,
          ),
      ],
    };

    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ...chips,
        const SizedBox(width: AppSpacing.xs),
        Text(
          '24 questions · 5 min',
          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, required this.color, required this.onColor});

  final String text;
  final Color color;
  final Color onColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm - 2,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSpacing.sm - 2),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: onColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
