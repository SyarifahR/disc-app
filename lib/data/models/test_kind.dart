enum TestKind {
  disc(
    assetPath: 'assets/tests/disc.json',
    title: 'DISC work style',
    quizLabel: 'DISC quiz',
  ),
  personality(
    assetPath: 'assets/tests/personality.json',
    title: 'Personality type',
    quizLabel: 'Personality type quiz',
  );

  const TestKind({
    required this.assetPath,
    required this.title,
    required this.quizLabel,
  });

  final String assetPath;
  final String title;
  final String quizLabel;
}
