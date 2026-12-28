import 'calculation_storage_service.dart';

class WebStorageService implements CalculationStorageService {
  WebStorageService._();

  static final WebStorageService instance = WebStorageService._();

  bool _initialized = false;

  @override
  bool get isInitialized => _initialized;

  @override
  Future<void> initialize() async {
    _initialized = true;
  }

  @override
  Future<void> close() async {
    _initialized = false;
  }
}
