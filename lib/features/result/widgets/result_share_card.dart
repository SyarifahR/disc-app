import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../data/models/disc_scores.dart';
import 'main_style_card.dart';
import 'score_chart.dart';
import 'share_card_frame.dart';

class ResultShareCard extends StatelessWidget {
  const ResultShareCard({
    super.key,
    required this.scores,
    required this.maxScore,
    required this.date,
    this.name,
  });

  static const double chartHeight = 150;

  final DiscScores scores;
  final int maxScore;
  final DateTime date;
  final String? name;

  @override
  Widget build(BuildContext context) {
    return ShareCardFrame(
      icon: Symbols.psychology_rounded,
      title: 'My DISC work style',
      date: date,
      name: name,
      children: [
        MainStyleCard(profile: scores.profile),
        AppCard(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: ScoreChart(
            scores: scores,
            maxScore: maxScore,
            height: chartHeight,
          ),
        ),
      ],
    );
  }
}
