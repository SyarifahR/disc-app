enum DiscType {
  d('D', 'Dominance'),
  i('I', 'Influence'),
  s('S', 'Steadiness'),
  c('C', 'Conscientiousness');

  const DiscType(this.letter, this.label);

  final String letter;
  final String label;

  static DiscType fromLetter(String letter) {
    final upper = letter.toUpperCase();
    return DiscType.values.firstWhere(
      (type) => type.letter == upper,
      orElse: () => throw FormatException('Unknown DISC type: $letter'),
    );
  }
}
