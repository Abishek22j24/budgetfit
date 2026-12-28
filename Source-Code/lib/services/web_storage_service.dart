import '../models/food_cost_record.dart';
import 'calculation_storage_service.dart';

class WebStorageService implements CalculationStorageService {
  WebStorageService._();

  static final WebStorageService instance = WebStorageService._();

  final List<FoodCostRecord> _records = [];
  int _nextId = 1;
  bool _initialized = false;

  @override
  bool get isInitialized => _initialized;

  @override
  Future<void> initialize() async {
    _initialized = true;
  }

  @override
  Future<int> insertRecord(FoodCostRecord record) async {
    try {
      if (!_initialized) {
        await initialize();
      }
      final id = _nextId++;
      _records.add(record.copyWith(id: id));
      return id;
    } catch (error) {
      throw DatabaseStorageException(
        'Could not save the calculation record in browser preview storage.',
        cause: error,
      );
    }
  }

  @override
  Future<List<FoodCostRecord>> getAllRecords() async {
    try {
      if (!_initialized) {
        await initialize();
      }
      final sorted = List<FoodCostRecord>.from(_records)
        ..sort((a, b) {
          final dateCompare = b.calculatedAt.compareTo(a.calculatedAt);
          if (dateCompare != 0) {
            return dateCompare;
          }
          return (b.id ?? 0).compareTo(a.id ?? 0);
        });
      return sorted;
    } catch (error) {
      throw DatabaseStorageException(
        'Could not load calculation history from browser preview storage.',
        cause: error,
      );
    }
  }

  @override
  Future<FoodCostRecord?> getRecordById(int id) async {
    try {
      if (!_initialized) {
        await initialize();
      }
      for (final record in _records) {
        if (record.id == id) {
          return record;
        }
      }
      return null;
    } catch (error) {
      throw DatabaseStorageException(
        'Could not retrieve the requested calculation record.',
        cause: error,
      );
    }
  }

  @override
  Future<int> deleteRecordById(int id) async {
    try {
      if (!_initialized) {
        await initialize();
      }
      final initialLength = _records.length;
      _records.removeWhere((record) => record.id == id);
      return initialLength - _records.length;
    } catch (error) {
      throw DatabaseStorageException(
        'Could not delete the selected calculation record.',
        cause: error,
      );
    }
  }

  @override
  Future<int> deleteAllRecords() async {
    try {
      if (!_initialized) {
        await initialize();
      }
      final count = _records.length;
      _records.clear();
      return count;
    } catch (error) {
      throw DatabaseStorageException(
        'Could not clear calculation history from browser preview storage.',
        cause: error,
      );
    }
  }

  @override
  Future<void> close() async {
    _initialized = false;
  }
}
