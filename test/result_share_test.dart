import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'package:disc_app/core/theme/app_theme.dart';
import 'package:disc_app/data/models/disc_scores.dart';
import 'package:disc_app/data/models/disc_type.dart';
import 'package:disc_app/features/result/export/result_image.dart';
import 'package:disc_app/features/result/widgets/result_share_card.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  DiscScores scoresOf(int d, int i, int s, int c) =>
      DiscScores({DiscType.d: d, DiscType.i: i, DiscType.s: s, DiscType.c: c});

  test('file name uses the date with zero padding', () {
    expect(resultFileName(DateTime(2026, 3, 8)), 'disc-result-2026-03-08.png');
  });

  test('date reads naturally on the card', () {
    expect(formatResultDate(DateTime(2026, 12, 18)), '18 Dec 2026');
  });

  final cases = {
    'single D': scoresOf(28, 12, 10, 14),
    'single I': scoresOf(10, 28, 12, 14),
    'single S': scoresOf(10, 12, 28, 14),
    'single C': scoresOf(10, 12, 14, 28),
    'blend C with D': scoresOf(27, 8, 9, 28),
    'blend S with C': scoresOf(10, 12, 30, 30),
    'balanced': scoresOf(20, 21, 22, 20),
  };

  for (final entry in cases.entries) {
    testWidgets('share card fits without overflow: ${entry.key}', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: FittedBox(
            child: ResultShareCard(
              scores: entry.value,
              maxScore: 30,
              date: DateTime(2026, 12, 18),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('My DISC work style'), findsOneWidget);
      expect(find.text('18 Dec 2026'), findsOneWidget);
    });
  }
}
