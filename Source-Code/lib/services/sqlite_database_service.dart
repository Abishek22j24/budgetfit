import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

import '../models/food_cost_record.dart';
import 'calculation_storage_service.dart';

class SqliteDatabaseService implements CalculationStorageService {
  SqliteDatabaseService._();

  static final SqliteDatabaseService instance = SqliteDatabaseService._();

  static const String databaseName = 'budgetfit.db';
  static const int databaseVersion = 1;

  static const String _createRecordsTableSql = '''
    CREATE TABLE IF NOT EXISTS ${FoodCostRecord.tableName} (
      ${FoodCostRecord.columnId} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${FoodCostRecord.columnMonthlyIncome} REAL NOT NULL,
      ${FoodCostRecord.columnGroceryExpenses} REAL NOT NULL,
      ${FoodCostRecord.columnDiningExpenses} REAL NOT NULL,
      ${FoodCostRecord.columnTotalFoodExpenditure} REAL NOT NULL,
      ${FoodCostRecord.columnFoodCostRatio} REAL NOT NULL,
      ${FoodCostRecord.columnRemainingIncome} REAL NOT NULL,
      ${FoodCostRecord.columnCalculatedAt} TEXT NOT NULL
    )
  ''';

  static const String _createCalculatedAtIndexSql = '''
    CREATE INDEX IF NOT EXISTS idx_${FoodCostRecord.tableName}_${FoodCostRecord.columnCalculatedAt}
    ON ${FoodCostRecord.tableName} (${FoodCostRecord.columnCalculatedAt} DESC)
  ''';

  Database? _database;

  @override
  bool get isInitialized => _database != null && _database!.isOpen;

  Future<Database> get database async {
    if (!isInitialized) {
      await initialize();
    }
    return _database!;
  }

  @override
  Future<void> initialize() async {
    if (isInitialized) {
      return;
    }

    final databasesPath = await getDatabasesPath();
    final dbPath = path.join(databasesPath, databaseName);

    _database = await openDatabase(
      dbPath,
      version: databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(_createRecordsTableSql);
    await db.execute(_createCalculatedAtIndexSql);
  }

  @override
  Future<void> close() async {
    final db = _database;
    _database = null;
    if (db != null && db.isOpen) {
      await db.close();
    }
  }
}
