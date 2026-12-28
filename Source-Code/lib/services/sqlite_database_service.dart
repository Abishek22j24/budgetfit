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

    try {
      final databasesPath = await getDatabasesPath();
      final dbPath = path.join(databasesPath, databaseName);

      _database = await openDatabase(
        dbPath,
        version: databaseVersion,
        onCreate: _onCreate,
      );
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Unable to initialize local calculation storage.',
        cause: error,
      );
    } catch (error) {
      throw DatabaseStorageException(
        'An unexpected error occurred while opening the database.',
        cause: error,
      );
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(_createRecordsTableSql);
    await db.execute(_createCalculatedAtIndexSql);
  }

  @override
  Future<int> insertRecord(FoodCostRecord record) async {
    try {
      final db = await database;
      return await db.insert(
        FoodCostRecord.tableName,
        record.toMap(includeId: false),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Could not save the calculation record to local storage.',
        cause: error,
      );
    } catch (error) {
      throw DatabaseStorageException(
        'An unexpected error occurred while saving the calculation.',
        cause: error,
      );
    }
  }

  @override
  Future<List<FoodCostRecord>> getAllRecords() async {
    try {
      final db = await database;
      final rows = await db.query(
        FoodCostRecord.tableName,
        orderBy:
            '${FoodCostRecord.columnCalculatedAt} DESC, ${FoodCostRecord.columnId} DESC',
      );
      return rows.map(FoodCostRecord.fromMap).toList();
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Could not load calculation history from local storage.',
        cause: error,
      );
    } catch (error) {
      throw DatabaseStorageException(
        'An unexpected error occurred while loading calculation history.',
        cause: error,
      );
    }
  }

  @override
  Future<FoodCostRecord?> getRecordById(int id) async {
    try {
      final db = await database;
      final rows = await db.query(
        FoodCostRecord.tableName,
        where: '${FoodCostRecord.columnId} = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (rows.isEmpty) {
        return null;
      }
      return FoodCostRecord.fromMap(rows.first);
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Could not retrieve the requested calculation record.',
        cause: error,
      );
    } catch (error) {
      throw DatabaseStorageException(
        'An unexpected error occurred while retrieving the calculation.',
        cause: error,
      );
    }
  }

  @override
  Future<int> deleteRecordById(int id) async {
    try {
      final db = await database;
      return await db.delete(
        FoodCostRecord.tableName,
        where: '${FoodCostRecord.columnId} = ?',
        whereArgs: [id],
      );
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Could not delete the selected calculation record.',
        cause: error,
      );
    } catch (error) {
      throw DatabaseStorageException(
        'An unexpected error occurred while deleting the calculation.',
        cause: error,
      );
    }
  }

  @override
  Future<int> deleteAllRecords() async {
    try {
      final db = await database;
      return await db.delete(FoodCostRecord.tableName);
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Could not clear calculation history from local storage.',
        cause: error,
      );
    } catch (error) {
      throw DatabaseStorageException(
        'An unexpected error occurred while clearing calculation history.',
        cause: error,
      );
    }
  }

  @override
  Future<void> close() async {
    try {
      final db = _database;
      _database = null;
      if (db != null && db.isOpen) {
        await db.close();
      }
    } on DatabaseException catch (error) {
      throw DatabaseStorageException(
        'Could not close local calculation storage cleanly.',
        cause: error,
      );
    }
  }
}
