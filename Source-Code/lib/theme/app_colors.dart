import 'package:material_ui/material_ui.dart';

class AppColors {
  const AppColors._();

  // Brand palette
  static const Color deepBlue = Color(0xFF0B3C5D);
  static const Color deepBlueLight = Color(0xFF1D5B85);
  static const Color deepBlueContainer = Color(0xFFDCEAF5);

  static const Color teal = Color(0xFF0F766E);
  static const Color tealLight = Color(0xFF2DD4BF);
  static const Color tealContainer = Color(0xFFCCFBF1);

  // Neutral palette (light)
  static const Color white = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF4F6F9);
  static const Color surfaceSubtleLight = Color(0xFFEDF1F5);
  static const Color borderLight = Color(0xFFD5DEE8);
  static const Color textPrimaryLight = Color(0xFF102A43);
  static const Color textSecondaryLight = Color(0xFF486581);

  // Neutral palette (dark)
  static const Color backgroundDark = Color(0xFF0B1520);
  static const Color surfaceDark = Color(0xFF112030);
  static const Color surfaceSubtleDark = Color(0xFF192D42);
  static const Color borderDark = Color(0xFF2B4258);
  static const Color textPrimaryDark = Color(0xFFF0F4F8);
  static const Color textSecondaryDark = Color(0xFF9FB3C8);

  // Semantic finance accents
  static const Color positive = Color(0xFF0F766E);
  static const Color caution = Color(0xFFB45309);
  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerDark = Color(0xFFF87171);

  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: deepBlue,
    onPrimary: white,
    primaryContainer: deepBlueContainer,
    onPrimaryContainer: Color(0xFF06253A),
    secondary: teal,
    onSecondary: white,
    secondaryContainer: tealContainer,
    onSecondaryContainer: Color(0xFF063F3B),
    tertiary: deepBlueLight,
    onTertiary: white,
    tertiaryContainer: Color(0xFFE0EEF8),
    onTertiaryContainer: Color(0xFF0A2E46),
    error: danger,
    onError: white,
    errorContainer: Color(0xFFFEE2E2),
    onErrorContainer: Color(0xFF7F1D1D),
    surface: white,
    onSurface: textPrimaryLight,
    surfaceContainerLowest: white,
    surfaceContainerLow: white,
    surfaceContainer: backgroundLight,
    surfaceContainerHigh: surfaceSubtleLight,
    surfaceContainerHighest: Color(0xFFE2E8F0),
    onSurfaceVariant: textSecondaryLight,
    outline: Color(0xFF829AB1),
    outlineVariant: borderLight,
    shadow: Color(0x140B3C5D),
    scrim: Color(0x52000000),
    inverseSurface: Color(0xFF102A43),
    onInverseSurface: white,
    inversePrimary: Color(0xFF9AC5E6),
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF7CC0EB),
    onPrimary: Color(0xFF06253A),
    primaryContainer: Color(0xFF144B73),
    onPrimaryContainer: Color(0xFFDCEAF5),
    secondary: tealLight,
    onSecondary: Color(0xFF042F2E),
    secondaryContainer: Color(0xFF115E59),
    onSecondaryContainer: Color(0xFFCCFBF1),
    tertiary: Color(0xFF94D2BD),
    onTertiary: Color(0xFF0B2E2B),
    tertiaryContainer: Color(0xFF1E4E4A),
    onTertiaryContainer: Color(0xFFD8F3EC),
    error: dangerDark,
    onError: Color(0xFF450A0A),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    surface: surfaceDark,
    onSurface: textPrimaryDark,
    surfaceContainerLowest: backgroundDark,
    surfaceContainerLow: surfaceDark,
    surfaceContainer: surfaceSubtleDark,
    surfaceContainerHigh: Color(0xFF21384F),
    surfaceContainerHighest: Color(0xFF2B4661),
    onSurfaceVariant: textSecondaryDark,
    outline: Color(0xFF627D98),
    outlineVariant: borderDark,
    shadow: Color(0x40000000),
    scrim: Color(0x80000000),
    inverseSurface: Color(0xFFF0F4F8),
    onInverseSurface: Color(0xFF102A43),
    inversePrimary: deepBlue,
  );
}
