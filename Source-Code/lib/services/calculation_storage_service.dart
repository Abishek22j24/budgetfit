abstract class CalculationStorageService {
  bool get isInitialized;

  Future<void> initialize();

  Future<void> close();
}
