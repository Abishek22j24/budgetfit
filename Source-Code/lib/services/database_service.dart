import 'calculation_storage_service.dart';
import 'database_service_factory_web.dart'
    if (dart.library.io) 'database_service_factory_io.dart';

class DatabaseService {
  const DatabaseService._();

  static final CalculationStorageService instance =
      createPlatformStorageService();
}
