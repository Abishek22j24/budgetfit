import 'food_cost_result.dart';

class FoodCostRecord {
  const FoodCostRecord({
    this.id,
    required this.monthlyIncome,
    required this.groceryExpenses,
    required this.diningExpenses,
    required this.totalFoodExpenditure,
    required this.foodCostRatio,
    required this.remainingIncome,
    required this.calculatedAt,
  });

  static const String tableName = 'food_cost_records';
  static const String columnId = 'id';
  static const String columnMonthlyIncome = 'monthly_income';
  static const String columnGroceryExpenses = 'grocery_expenses';
  static const String columnDiningExpenses = 'dining_expenses';
  static const String columnTotalFoodExpenditure = 'total_food_expenditure';
  static const String columnFoodCostRatio = 'food_cost_ratio';
  static const String columnRemainingIncome = 'remaining_income';
  static const String columnCalculatedAt = 'calculated_at';

  final int? id;
  final double monthlyIncome;
  final double groceryExpenses;
  final double diningExpenses;
  final double totalFoodExpenditure;
  final double foodCostRatio;
  final double remainingIncome;
  final DateTime calculatedAt;

  factory FoodCostRecord.fromResult(
    FoodCostResult result, {
    int? id,
    DateTime? calculatedAt,
  }) {
    return FoodCostRecord(
      id: id,
      monthlyIncome: result.monthlyIncome,
      groceryExpenses: result.groceryExpenses,
      diningExpenses: result.diningExpenses,
      totalFoodExpenditure: result.totalFoodExpenditure,
      foodCostRatio: result.foodCostRatio,
      remainingIncome: result.remainingIncome,
      calculatedAt: calculatedAt ?? DateTime.now(),
    );
  }

  factory FoodCostRecord.fromMap(Map<String, Object?> map) {
    final rawDate = map[columnCalculatedAt];
    final parsedDate = rawDate is String
        ? (DateTime.tryParse(rawDate) ?? DateTime.now())
        : DateTime.now();

    return FoodCostRecord(
      id: (map[columnId] as num?)?.toInt(),
      monthlyIncome: _readDouble(map[columnMonthlyIncome]),
      groceryExpenses: _readDouble(map[columnGroceryExpenses]),
      diningExpenses: _readDouble(map[columnDiningExpenses]),
      totalFoodExpenditure: _readDouble(map[columnTotalFoodExpenditure]),
      foodCostRatio: _readDouble(map[columnFoodCostRatio]),
      remainingIncome: _readDouble(map[columnRemainingIncome]),
      calculatedAt: parsedDate,
    );
  }

  Map<String, Object?> toMap({bool includeId = true}) {
    final map = <String, Object?>{
      columnMonthlyIncome: monthlyIncome,
      columnGroceryExpenses: groceryExpenses,
      columnDiningExpenses: diningExpenses,
      columnTotalFoodExpenditure: totalFoodExpenditure,
      columnFoodCostRatio: foodCostRatio,
      columnRemainingIncome: remainingIncome,
      columnCalculatedAt: calculatedAt.toIso8601String(),
    };

    if (includeId && id != null) {
      map[columnId] = id;
    }

    return map;
  }

  FoodCostResult toResult() {
    final groceryShare = totalFoodExpenditure > 0
        ? (groceryExpenses / totalFoodExpenditure) * 100
        : 0.0;
    final diningShare = totalFoodExpenditure > 0
        ? (diningExpenses / totalFoodExpenditure) * 100
        : 0.0;

    return FoodCostResult(
      monthlyIncome: monthlyIncome,
      groceryExpenses: groceryExpenses,
      diningExpenses: diningExpenses,
      totalFoodExpenditure: totalFoodExpenditure,
      foodCostRatio: foodCostRatio,
      remainingIncome: remainingIncome,
      grocerySharePercent: groceryShare,
      diningSharePercent: diningShare,
    );
  }

  FoodCostRecord copyWith({
    int? id,
    double? monthlyIncome,
    double? groceryExpenses,
    double? diningExpenses,
    double? totalFoodExpenditure,
    double? foodCostRatio,
    double? remainingIncome,
    DateTime? calculatedAt,
  }) {
    return FoodCostRecord(
      id: id ?? this.id,
      monthlyIncome: monthlyIncome ?? this.monthlyIncome,
      groceryExpenses: groceryExpenses ?? this.groceryExpenses,
      diningExpenses: diningExpenses ?? this.diningExpenses,
      totalFoodExpenditure: totalFoodExpenditure ?? this.totalFoodExpenditure,
      foodCostRatio: foodCostRatio ?? this.foodCostRatio,
      remainingIncome: remainingIncome ?? this.remainingIncome,
      calculatedAt: calculatedAt ?? this.calculatedAt,
    );
  }

  static double _readDouble(Object? value) {
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      return double.tryParse(value) ?? 0;
    }
    return 0;
  }
}
