import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:disc_app/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Intro screen shows DISC overview and start button', (
    tester,
  ) async {
    await tester.pumpWidget(const DiscApp());

    expect(find.text('Discover your work style'), findsOneWidget);
    expect(find.text('What is DISC?'), findsOneWidget);
    expect(find.text('Dominance'), findsOneWidget);
    expect(find.text('Conscientiousness'), findsOneWidget);

    await tester.tap(find.text('Start the quiz'));
    await tester.pump();

    expect(find.text('The quiz screen is coming next.'), findsOneWidget);
  });
}
