class CurrencyFormatter {
  const CurrencyFormatter._();

  static const String symbol = '₹';

  static String formatInr(double amount, {int decimals = 2}) {
    final isNegative = amount < 0;
    final fixed = amount.abs().toStringAsFixed(decimals);
    final parts = fixed.split('.');
    final integerPart = parts[0];
    final grouped = _groupIndianDigits(integerPart);
    final sign = isNegative ? '-' : '';

    if (decimals <= 0 || parts.length < 2) {
      return '$sign$symbol$grouped';
    }
    return '$sign$symbol$grouped.${parts[1]}';
  }

  static String formatPercent(double value, {int decimals = 1}) {
    return '${value.toStringAsFixed(decimals)}%';
  }

  static String _groupIndianDigits(String digits) {
    if (digits.length <= 3) {
      return digits;
    }

    final lastThree = digits.substring(digits.length - 3);
    final remaining = digits.substring(0, digits.length - 3);
    final buffer = StringBuffer();

    for (var i = 0; i < remaining.length; i++) {
      final positionFromRight = remaining.length - i;
      buffer.write(remaining[i]);
      if (positionFromRight > 1 && positionFromRight.isOdd) {
        buffer.write(',');
      }
    }

    return '${buffer.toString()},$lastThree';
  }
}
