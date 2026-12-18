import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/disc_type_colors.dart';
import '../../core/widgets/accent_card.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/content_width.dart';
import '../../core/widgets/gradient_header.dart';
import '../../core/widgets/info_note.dart';
import '../../data/models/disc_type.dart';
import 'quiz_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  void _start(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const QuizScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const GradientHeader(
            icon: Symbols.psychology_rounded,
            title: 'Discover your work style',
            subtitle:
                'A short DISC quiz about how you like to work, '
                'communicate and make decisions.',
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                child: ContentWidth(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AccentCard(
                        icon: Symbols.timer_rounded,
                        title: 'Takes about 5 minutes',
                        text:
                            'Pick the answer that sounds most like you at '
                            'work. There are no right or wrong answers.',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text('What is DISC?', style: AppTextStyles.h2),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'DISC is a simple model that describes four styles '
                        'people show at work. Most people use all four, with '
                        'one or two that feel most natural.',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const _DiscTypeGrid(),
                      const SizedBox(height: AppSpacing.lg),
                      const InfoNote(text: AppStrings.selfReflectionNote),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(AppSpacing.screenPadding),
        child: ContentWidth(
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _start(context),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Symbols.arrow_forward_rounded),
              label: const Text('Start the quiz'),
            ),
          ),
        ),
      ),
    );
  }
}

class _DiscTypeGrid extends StatelessWidget {
  const _DiscTypeGrid();

  @override
  Widget build(BuildContext context) {
    const types = DiscType.values;
    return Column(
      children: [
        for (var i = 0; i < types.length; i += 2) ...[
          if (i > 0) const SizedBox(height: AppSpacing.cardGap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _DiscTypeTile(type: types[i])),
                const SizedBox(width: AppSpacing.cardGap),
                Expanded(child: _DiscTypeTile(type: types[i + 1])),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _DiscTypeTile extends StatelessWidget {
  const _DiscTypeTile({required this.type});

  static const Map<DiscType, String> _keywords = {
    DiscType.d: 'Direct, decisive, results-driven',
    DiscType.i: 'Outgoing, upbeat, people-focused',
    DiscType.s: 'Calm, patient, supportive',
    DiscType.c: 'Careful, precise, quality-focused',
  };

  final DiscType type;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: type.color,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            type.letter,
            style: AppTextStyles.h1.copyWith(color: type.onColor),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            type.label,
            style: AppTextStyles.label.copyWith(
              color: type.onColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            _keywords[type]!,
            style: AppTextStyles.bodySmall.copyWith(color: type.onColor),
          ),
        ],
      ),
    );
  }
}
