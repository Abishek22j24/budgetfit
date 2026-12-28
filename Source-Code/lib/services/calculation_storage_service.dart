import '../models/food_cost_record.dart';

class DatabaseStorageException implements Exception {
  const DatabaseStorageException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

abstract class CalculationStorageService {
  bool get isInitialized;

  Future<void> initialize();

  Future<int> insertRecord(FoodCostRecord record);

  Future<List<FoodCostRecord>> getAllRecords();

  Future<FoodCostRecord?> getRecordById(int id);

  Future<int> deleteRecordById(int id);

  Future<int> deleteAllRecords();

  Future<void> close();
}
