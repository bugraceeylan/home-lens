import 'package:flutter/material.dart';

/// Home Lens is a dark product. The app uses [dark] as both `theme` and
/// `darkTheme`. Do not wrap individual screens in another [Theme].
abstract final class AppTheme {
  static const Color _seed = Color(0xFF00FF88);
  static const Color _surface = Color(0xFF131313);
  static const Color _onSurface = Color(0xFFE5E2E1);
  static const Color _primaryContainer = Color(0xFF00FF88);
  static const Color _onPrimary = Color(0xFF003919);
  static const Color _primary = Color(0xFFF1FFEF);
  static const Color _surfaceContainer = Color(0xFF201F1F);
  static const Color _surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color _surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color _surfaceContainerHighest = Color(0xFF353534);
  static const Color _surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color _onSurfaceVariant = Color(0xFFB9CBB9);
  static const Color _outline = Color(0xFF849585);
  static const Color _outlineVariant = Color(0xFF3B4B3D);
  static const Color _error = Color(0xFFFFB4AB);
  static const Color _errorContainer = Color(0xFF93000A);
  static const Color _onError = Color(0xFF690005);
  static const Color _onErrorContainer = Color(0xFFFFDAD6);
  static const Color _surfaceTint = Color(0xFF00E479);
  static const Color _secondary = Color(0xFFFFB95F);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _seed),
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme.dark(
      primary: _primary,
      onPrimary: _onPrimary,
      primaryContainer: _primaryContainer,
      onPrimaryContainer: Color(0xFF007139),
      secondary: _secondary,
      onSecondary: Color(0xFF472A00),
      secondaryContainer: Color(0xFFEE9800),
      onSecondaryContainer: Color(0xFF5B3800),
      tertiary: Color(0xFFEEFFF3),
      onTertiary: Color(0xFF003824),
      tertiaryContainer: Color(0xFF6AF7BA),
      onTertiaryContainer: Color(0xFF00704C),
      error: _error,
      onError: _onError,
      errorContainer: _errorContainer,
      onErrorContainer: _onErrorContainer,
      surface: _surface,
      onSurface: _onSurface,
      surfaceContainer: _surfaceContainer,
      surfaceContainerLow: _surfaceContainerLow,
      surfaceContainerHigh: _surfaceContainerHigh,
      surfaceContainerHighest: _surfaceContainerHighest,
      surfaceContainerLowest: _surfaceContainerLowest,
      onSurfaceVariant: _onSurfaceVariant,
      outline: _outline,
      outlineVariant: _outlineVariant,
      inverseSurface: _onSurface,
      onInverseSurface: Color(0xFF313030),
      inversePrimary: Color(0xFF006D37),
      surfaceTint: _surfaceTint,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: _textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),
    );
  }

  static const TextTheme _textTheme = TextTheme(
    headlineLarge: TextStyle(
      fontSize: 26,
      height: 34 / 26,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.52,
    ),
    headlineSmall: TextStyle(
      fontSize: 20,
      height: 28 / 20,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
    ),
    titleMedium: TextStyle(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w700,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.24,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      height: 14 / 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.66,
    ),
    bodyMedium: TextStyle(
      fontSize: 15,
      height: 24 / 15,
      fontWeight: FontWeight.w400,
    ),
    bodyLarge: TextStyle(
      fontSize: 18,
      height: 28 / 18,
      fontWeight: FontWeight.w400,
    ),
  );
}
