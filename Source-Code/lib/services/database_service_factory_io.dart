import 'calculation_storage_service.dart';
import 'sqlite_database_service.dart';

CalculationStorageService createPlatformStorageService() =>
    SqliteDatabaseService.instance;
