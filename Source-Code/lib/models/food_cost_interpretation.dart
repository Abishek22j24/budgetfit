enum FoodSpendingTier {
  lower,
  moderate,
  higher,
  veryHigh,
}

class FoodCostInterpretation {
  const FoodCostInterpretation({
    required this.tier,
    required this.label,
    required this.rangeLabel,
    required this.explanation,
  });

  static const String disclaimer =
      'These categories are illustrative spending indicators only, not '
      'universal financial recommendations. Actual household budgets vary by '
      'size, location, and priorities.';

  final FoodSpendingTier tier;
  final String label;
  final String rangeLabel;
  final String explanation;
}
