import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/personality_scores.dart';

class PreferenceBars extends StatelessWidget {
  const PreferenceBars({super.key, required this.scores});

  final PersonalityScores scores;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, dimension) in TypeDimension.values.indexed) ...[
          if (index > 0) const SizedBox(height: AppSpacing.lg),
          PreferenceBar(scores: scores, dimension: dimension),
        ],
      ],
    );
  }
}

class PreferenceBar extends StatelessWidget {
  const PreferenceBar({
    super.key,
    required this.scores,
    required this.dimension,
  });

  static const double _scoreWidth = 56;

  final PersonalityScores scores;
  final TypeDimension dimension;

  @override
  Widget build(BuildContext context) {
    final chosen = scores.letterFor(dimension);
    final first = scores.percentFor(dimension, dimension.first);
    final second = 100 - first;
    final strength = scores.strengthFor(dimension);
    final firstChosen = chosen == dimension.first;

    TextStyle scoreStyle(bool isChosen) => AppTextStyles.label.copyWith(
      color: isChosen ? AppColors.primaryDark : AppColors.textSecondary,
      fontWeight: isChosen ? FontWeight.w700 : FontWeight.w400,
    );

    TextStyle nameStyle(bool isChosen) => AppTextStyles.caption.copyWith(
      color: isChosen ? AppColors.textPrimary : AppColors.textSecondary,
      fontWeight: isChosen ? FontWeight.w600 : FontWeight.w400,
    );

    return Semantics(
      label:
          '${dimension.question}: ${dimension.labelFor(chosen)}, '
          '${scores.percentFor(dimension, chosen)} percent, '
          '${strength.label.toLowerCase()} preference',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  dimension.question,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              _StrengthPill(strength: strength),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              SizedBox(
                width: _scoreWidth,
                child: Text(
                  '${dimension.first} $first%',
                  style: scoreStyle(firstChosen),
                ),
              ),
              Expanded(
                child: _SplitBar(
                  first: first,
                  second: second,
                  firstChosen: firstChosen,
                ),
              ),
              SizedBox(
                width: _scoreWidth,
                child: Text(
                  '$second% ${dimension.second}',
                  textAlign: TextAlign.end,
                  style: scoreStyle(!firstChosen),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Expanded(
                child: Text(
                  dimension.firstLabel,
                  style: nameStyle(firstChosen),
                ),
              ),
              Expanded(
                child: Text(
                  dimension.secondLabel,
                  textAlign: TextAlign.end,
                  style: nameStyle(!firstChosen),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SplitBar extends StatelessWidget {
  const _SplitBar({
    required this.first,
    required this.second,
    required this.firstChosen,
  });

  final int first;
  final int second;
  final bool firstChosen;

  @override
  Widget build(BuildContext context) {
    const strong = AppColors.primary;
    const soft = AppColors.primaryLight;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: SizedBox(
        height: AppSizes.progressHeight,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (first > 0)
              Expanded(
                flex: first,
                child: ColoredBox(color: firstChosen ? strong : soft),
              ),
            if (first > 0 && second > 0) const SizedBox(width: 2),
            if (second > 0)
              Expanded(
                flex: second,
                child: ColoredBox(color: firstChosen ? soft : strong),
              ),
          ],
        ),
      ),
    );
  }
}

class _StrengthPill extends StatelessWidget {
  const _StrengthPill({required this.strength});

  final PreferenceStrength strength;

  @override
  Widget build(BuildContext context) {
    final strong = strength.index >= PreferenceStrength.moderate.index;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: strong ? AppColors.primaryLight : AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        strength.label,
        style: AppTextStyles.caption.copyWith(
          color: strong ? AppColors.primaryDark : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
