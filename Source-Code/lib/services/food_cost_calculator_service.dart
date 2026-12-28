import '../models/food_cost_result.dart';

class FoodCostCalculatorService {
  const FoodCostCalculatorService();

  FoodCostResult calculate({
    required double monthlyIncome,
    required double groceryExpenses,
    required double diningExpenses,
  }) {
    final safeIncome = _sanitizeAmount(monthlyIncome);
    final safeGroceries = _sanitizeAmount(groceryExpenses);
    final safeDining = _sanitizeAmount(diningExpenses);

    final totalFoodExpenditure = safeGroceries + safeDining;
    final foodCostRatio =
        safeIncome > 0 ? (totalFoodExpenditure / safeIncome) * 100 : 0.0;
    final remainingIncome = safeIncome - totalFoodExpenditure;

    final grocerySharePercent = totalFoodExpenditure > 0
        ? (safeGroceries / totalFoodExpenditure) * 100
        : 0.0;
    final diningSharePercent = totalFoodExpenditure > 0
        ? (safeDining / totalFoodExpenditure) * 100
        : 0.0;

    return FoodCostResult(
      monthlyIncome: safeIncome,
      groceryExpenses: safeGroceries,
      diningExpenses: safeDining,
      totalFoodExpenditure: totalFoodExpenditure,
      foodCostRatio: foodCostRatio,
      remainingIncome: remainingIncome,
      grocerySharePercent: grocerySharePercent,
      diningSharePercent: diningSharePercent,
    );
  }

  double _sanitizeAmount(double value) {
    if (value.isNaN || value.isInfinite || value < 0) {
      return 0;
    }
    return value;
  }
}
