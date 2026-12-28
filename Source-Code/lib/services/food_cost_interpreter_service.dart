import '../models/food_cost_interpretation.dart';

class FoodCostInterpreterService {
  const FoodCostInterpreterService();

  FoodCostInterpretation interpret(double foodCostRatio) {
    final safeRatio = (foodCostRatio.isNaN || foodCostRatio.isInfinite)
        ? 0.0
        : foodCostRatio;

    if (safeRatio < 20) {
      return const FoodCostInterpretation(
        tier: FoodSpendingTier.lower,
        label: 'Lower Food Spending',
        rangeLabel: 'Below 20%',
        explanation:
            'Food expenses make up a smaller share of monthly household '
            'income across these illustrative spending bands.',
      );
    }

    if (safeRatio < 35) {
      return const FoodCostInterpretation(
        tier: FoodSpendingTier.moderate,
        label: 'Moderate Food Spending',
        rangeLabel: '20% to below 35%',
        explanation:
            'Food expenses represent a moderate share of monthly household '
            'income across these illustrative spending bands.',
      );
    }

    if (safeRatio < 50) {
      return const FoodCostInterpretation(
        tier: FoodSpendingTier.higher,
        label: 'Higher Food Spending',
        rangeLabel: '35% to below 50%',
        explanation:
            'Food expenses account for a larger share of monthly household '
            'income across these illustrative spending bands.',
      );
    }

    return const FoodCostInterpretation(
      tier: FoodSpendingTier.veryHigh,
      label: 'Very High Food Spending',
      rangeLabel: '50% and above',
      explanation:
          'Food expenses represent half or more of monthly household income '
          'based on the figures entered.',
    );
  }
}
