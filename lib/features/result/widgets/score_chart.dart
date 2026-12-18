import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/disc_type_colors.dart';
import '../../../data/models/disc_scores.dart';
import '../../../data/models/disc_type.dart';

class ScoreChart extends StatelessWidget {
  const ScoreChart({
    super.key,
    required this.scores,
    required this.maxScore,
    this.height = defaultHeight,
  });

  static const double defaultHeight = 180;
  static const double barWidth = 32;

  final DiscScores scores;
  final int maxScore;
  final double height;

  Widget _title(TitleMeta meta, String text, TextStyle style) {
    return SideTitleWidget(
      meta: meta,
      space: AppSpacing.xs,
      child: Text(text, style: style),
    );
  }

  @override
  Widget build(BuildContext context) {
    const types = DiscType.values;
    final summary = [for (final type in types) '${type.label} ${scores[type]}']
        .join(', ');

    return Semantics(
      label: 'Scores out of $maxScore: $summary',
      child: ExcludeSemantics(
        child: SizedBox(
          height: height,
          child: BarChart(
            BarChartData(
              minY: 0,
              maxY: maxScore.toDouble(),
              alignment: BarChartAlignment.spaceAround,
              barTouchData: BarTouchData(enabled: false),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                drawVerticalLine: false,
                horizontalInterval: maxScore / 5,
                getDrawingHorizontalLine: (_) =>
                    const FlLine(color: AppColors.border, strokeWidth: 1),
              ),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: AppSpacing.xl,
                    getTitlesWidget: (value, meta) => _title(
                      meta,
                      '${scores[types[value.toInt()]]}',
                      AppTextStyles.label.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: AppSpacing.xxl,
                    getTitlesWidget: (value, meta) => _title(
                      meta,
                      types[value.toInt()].letter,
                      AppTextStyles.h3.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
              barGroups: [
                for (final (index, type) in types.indexed)
                  BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: scores[type].toDouble(),
                        color: type.color,
                        width: barWidth,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(AppSpacing.sm),
                        ),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: maxScore.toDouble(),
                          color: AppColors.surfaceMuted,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
