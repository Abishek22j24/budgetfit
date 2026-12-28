class FoodCostResult {
  const FoodCostResult({
    required this.monthlyIncome,
    required this.groceryExpenses,
    required this.diningExpenses,
    required this.totalFoodExpenditure,
    required this.foodCostRatio,
    required this.remainingIncome,
    this.grocerySharePercent = 0,
    this.diningSharePercent = 0,
  });

  const FoodCostResult.empty()
      : monthlyIncome = 0,
        groceryExpenses = 0,
        diningExpenses = 0,
        totalFoodExpenditure = 0,
        foodCostRatio = 0,
        remainingIncome = 0,
        grocerySharePercent = 0,
        diningSharePercent = 0;

  final double monthlyIncome;
  final double groceryExpenses;
  final double diningExpenses;
  final double totalFoodExpenditure;
  final double foodCostRatio;
  final double remainingIncome;
  final double grocerySharePercent;
  final double diningSharePercent;

  bool get isIncomeZero => monthlyIncome <= 0;

  bool get isOverIncome => remainingIncome < 0;

  bool get hasFoodExpenses => totalFoodExpenditure > 0;
}
