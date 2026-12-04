import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  /// Main color of HollyList: the red of the logo.
  static const Color primarySeed = Color(0xFF721414);

  /* Custom colors (easy to change) */
  static const Color successColor = Color(0xFF2E7D32);
  static const Color errorColor = Color(0xFFE53935);
  static const Color warningColor = Color(0xFFFF9800);

  /// LIGHT THEME
  static ThemeData light() => _buildTheme(Brightness.light);

  /// DARK THEME
  static ThemeData dark() => _buildTheme(Brightness.dark);

  /// Builds the theme of a brightness: light and dark only differ by their colors.
  static ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primarySeed,
      brightness: brightness,
      /* Keeps the primary color close to the red of the logo, instead of a paler tone */
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );
    final roundedShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,

      /* Large enough for a finger on every device: a browser would make the buttons smaller */
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,

      extensions: [
        brightness == Brightness.light ? StatusColors.light : StatusColors.dark,
      ],

      scaffoldBackgroundColor: colorScheme.surface,

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colorScheme.surfaceContainerLow,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          shape: roundedShape,
          elevation: 1,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          side: BorderSide(color: colorScheme.primary),
          shape: roundedShape,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: colorScheme.primary),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
    );
  }
}
