import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/accent_card.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/content_width.dart';
import '../../core/widgets/gradient_header.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  static const List<_DiscType> _types = [
    _DiscType(
      letter: 'D',
      name: 'Dominance',
      description:
          'Direct and decisive. Likes clear goals, quick results '
          'and taking charge.',
      color: AppColors.typeD,
      onColor: AppColors.textOnPrimary,
    ),
    _DiscType(
      letter: 'I',
      name: 'Influence',
      description:
          'Outgoing and upbeat. Enjoys working with people, '
          'sharing ideas and building energy.',
      color: AppColors.typeI,
      onColor: AppColors.textPrimary,
    ),
    _DiscType(
      letter: 'S',
      name: 'Steadiness',
      description:
          'Calm and dependable. Values teamwork, consistency '
          'and supporting others.',
      color: AppColors.typeS,
      onColor: AppColors.textPrimary,
    ),
    _DiscType(
      letter: 'C',
      name: 'Conscientiousness',
      description:
          'Careful and precise. Focuses on accuracy, quality '
          'and doing things right.',
      color: AppColors.typeC,
      onColor: AppColors.textOnPrimary,
    ),
  ];

  void _start(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('The quiz screen is coming next.')),
      );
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
                      const SizedBox(height: AppSpacing.xl),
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
                      AppCard(
                        child: Column(
                          children: [
                            for (final (index, type) in _types.indexed) ...[
                              if (index > 0)
                                const Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: AppSpacing.md,
                                  ),
                                  child: Divider(),
                                ),
                              _DiscTypeRow(type: type),
                            ],
                          ],
                        ),
                      ),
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

class _DiscType {
  const _DiscType({
    required this.letter,
    required this.name,
    required this.description,
    required this.color,
    required this.onColor,
  });

  final String letter;
  final String name;
  final String description;
  final Color color;
  final Color onColor;
}

class _DiscTypeRow extends StatelessWidget {
  const _DiscTypeRow({required this.type});

  final _DiscType type;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppSizes.minTapTarget,
          height: AppSizes.minTapTarget,
          decoration: BoxDecoration(color: type.color, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            type.letter,
            style: AppTextStyles.h2.copyWith(
              color: type.onColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(type.name, style: AppTextStyles.h3),
              const SizedBox(height: AppSpacing.xs),
              Text(
                type.description,
                style: AppTextStyles.bodySmall.copyWith(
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
