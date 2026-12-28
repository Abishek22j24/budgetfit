import 'calculation_storage_service.dart';
import 'web_storage_service.dart';

CalculationStorageService createPlatformStorageService() =>
    WebStorageService.instance;
