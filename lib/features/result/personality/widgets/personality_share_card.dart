import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_card.dart';
import '../../../../data/models/personality_scores.dart';
import '../../widgets/share_card_frame.dart';
import 'preference_bars.dart';
import 'type_card.dart';

class PersonalityShareCard extends StatelessWidget {
  const PersonalityShareCard({
    super.key,
    required this.scores,
    required this.date,
    this.name,
  });

  final PersonalityScores scores;
  final DateTime date;
  final String? name;

  @override
  Widget build(BuildContext context) {
    return ShareCardFrame(
      icon: Symbols.fingerprint_rounded,
      title: 'My personality type',
      date: date,
      name: name,
      children: [
        TypeCard(code: scores.code),
        AppCard(child: PreferenceBars(scores: scores)),
      ],
    );
  }
}
