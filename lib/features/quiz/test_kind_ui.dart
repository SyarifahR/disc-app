import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/test_kind.dart';

extension TestKindUi on TestKind {
  IconData get icon => switch (this) {
    TestKind.disc => Symbols.psychology_rounded,
    TestKind.personality => Symbols.fingerprint_rounded,
  };

  String get introTitle => switch (this) {
    TestKind.disc => 'Discover your work style',
    TestKind.personality => 'Find your personality type',
  };

  String get introSubtitle => switch (this) {
    TestKind.disc =>
      'A short DISC quiz about how you like to work, communicate and make '
          'decisions.',
    TestKind.personality =>
      'A short quiz about four everyday preferences that shape how you work.',
  };

  String get summary => switch (this) {
    TestKind.disc => 'How you like to work, communicate and make decisions.',
    TestKind.personality =>
      'Four letters about where you get energy, how you think and how you '
          'plan.',
  };
}
