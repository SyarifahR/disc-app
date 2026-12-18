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
import '../../data/models/personality_scores.dart';
import '../../data/models/test_kind.dart';
import 'quiz_screen.dart';
import 'test_kind_ui.dart';

class TestIntroScreen extends StatelessWidget {
  const TestIntroScreen({super.key, required this.kind});

  final TestKind kind;

  void _start(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => QuizScreen(kind: kind)));
  }

  @override
  Widget build(BuildContext context) {
    final secondary = AppTextStyles.bodySmall.copyWith(
      color: AppColors.textSecondary,
    );

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            icon: kind.icon,
            title: kind.introTitle,
            subtitle: kind.introSubtitle,
          ),
          Expanded(
            child: SingleChildScrollView(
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
                    ...switch (kind) {
                      TestKind.disc => [
                        Text('What is DISC?', style: AppTextStyles.h2),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'DISC is a simple model that describes four styles '
                          'people show at work. Most people use all four, '
                          'with one or two that feel most natural.',
                          style: secondary,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const _DiscTypeGrid(),
                      ],
                      TestKind.personality => [
                        Text(
                          'What is a personality type?',
                          style: AppTextStyles.h2,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'This quiz looks at four pairs of preferences. You '
                          'lean towards one side of each pair, and the four '
                          'letters together make your type, such as ENFP. '
                          'Everyone uses both sides; the letters show which '
                          'feels more natural.',
                          style: secondary,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const _PreferencePairs(),
                      ],
                    },
                    const SizedBox(height: AppSpacing.lg),
                    const InfoNote(text: AppStrings.selfReflectionNote),
                  ],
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

class _PreferencePairs extends StatelessWidget {
  const _PreferencePairs();

  static const Map<String, String> _hints = {
    'E': 'People and action',
    'I': 'Quiet and reflection',
    'S': 'Facts and details',
    'N': 'Patterns and ideas',
    'T': 'Logic and fairness',
    'F': 'People and values',
    'J': 'Plans and closure',
    'P': 'Flexible and open',
  };

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          for (final (index, dimension) in TypeDimension.values.indexed) ...[
            if (index > 0)
              const Divider(height: AppSpacing.xl, color: AppColors.border),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dimension.question,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Expanded(
                      child: _PoleLabel(
                        letter: dimension.first,
                        label: dimension.firstLabel,
                        hint: _hints[dimension.first]!,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _PoleLabel(
                        letter: dimension.second,
                        label: dimension.secondLabel,
                        hint: _hints[dimension.second]!,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PoleLabel extends StatelessWidget {
  const _PoleLabel({
    required this.letter,
    required this.label,
    required this.hint,
  });

  final String letter;
  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    const badge = AppSizes.iconList + AppSpacing.sm;

    return Row(
      children: [
        Container(
          width: badge,
          height: badge,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(AppSpacing.sm),
          ),
          child: Text(
            letter,
            style: AppTextStyles.label.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.label.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                hint,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
