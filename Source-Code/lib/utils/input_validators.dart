class InputValidators {
  const InputValidators._();

  static String? validateMonthlyIncome(String? rawValue) {
    final value = rawValue?.trim() ?? '';
    if (value.isEmpty) {
      return 'Monthly household income is required.';
    }

    final parsed = double.tryParse(value);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) {
      return 'Enter a valid numeric amount for income.';
    }

    if (parsed <= 0) {
      return 'Monthly income must be greater than zero.';
    }

    return null;
  }

  static String? validateExpense(
    String? rawValue, {
    required String fieldLabel,
  }) {
    final value = rawValue?.trim() ?? '';
    if (value.isEmpty) {
      return null;
    }

    final parsed = double.tryParse(value);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) {
      return 'Enter a valid numeric amount for $fieldLabel.';
    }

    if (parsed < 0) {
      return '$fieldLabel cannot be negative.';
    }

    return null;
  }

  static double parseAmountOrZero(String? rawValue) {
    final value = rawValue?.trim() ?? '';
    if (value.isEmpty) {
      return 0;
    }
    final parsed = double.tryParse(value);
    if (parsed == null || parsed.isNaN || parsed.isInfinite) {
      return 0;
    }
    return parsed;
  }
}
