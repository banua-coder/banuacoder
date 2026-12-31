import 'package:material_ui/material_ui.dart';

import 'cleo_colors.dart';
import 'cleo_tokens.dart';

/// Cleo's brand theme — honey/rust/sage/ink palette and Fraunces + Plus
/// Jakarta Sans type, recovered from `cleomembership_1.8.apk` and extended
/// per docs/design/storybook/. Foil (black+gold) is deliberately absent
/// here — it lives only on [CleoTokens] so it can't leak into everyday UI.
class CleoTheme {
  static ThemeData light() {
    final tokens = CleoTokens.light();

    final textTheme = TextTheme(
      displayLarge: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 44,
        fontWeight: FontWeight.w600,
        height: 1.08,
        color: CleoColors.textPrimary,
      ),
      displayMedium: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 34,
        fontWeight: FontWeight.w600,
        height: 1.15,
        color: CleoColors.textPrimary,
      ),
      displaySmall: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: CleoColors.textPrimary,
      ),
      headlineLarge: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: CleoColors.textPrimary,
      ),
      headlineMedium: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: CleoColors.textPrimary,
      ),
      headlineSmall: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: CleoColors.textPrimary,
      ),
      titleLarge: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: CleoColors.textPrimary,
      ),
      titleMedium: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: CleoColors.textPrimary,
      ),
      titleSmall: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: CleoColors.textMuted,
      ),
      bodyLarge: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: CleoColors.textPrimary,
      ),
      bodyMedium: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: CleoColors.textMuted,
      ),
      bodySmall: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: CleoColors.textFaint,
      ),
      labelLarge: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      labelMedium: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: CleoColors.textMuted,
      ),
      labelSmall: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: CleoColors.textFaint,
      ),
    );

    final colorScheme = ColorScheme.light(
      primary: CleoColors.honey400,
      onPrimary: Colors.white,
      primaryContainer: CleoColors.honey200,
      onPrimaryContainer: CleoColors.rust600,
      secondary: CleoColors.rust500,
      onSecondary: Colors.white,
      secondaryContainer: CleoColors.sage200,
      onSecondaryContainer: CleoColors.sage600,
      tertiary: CleoColors.sage400,
      onTertiary: CleoColors.ink900,
      surface: CleoColors.bgElevated,
      onSurface: CleoColors.textPrimary,
      surfaceTint: Colors.transparent,
      error: CleoColors.danger,
      onError: Colors.white,
      errorContainer: CleoColors.dangerBg,
      onErrorContainer: CleoColors.danger,
      outline: CleoColors.border,
      outlineVariant: CleoColors.borderSoft,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: CleoColors.bg,
      textTheme: textTheme,
      fontFamily: 'packages/cleo_ui_kit/Plus Jakarta Sans',
      extensions: [tokens],
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CleoColors.rust500,
          foregroundColor: Colors.white,
          disabledBackgroundColor: CleoColors.rust500.withValues(alpha: 0.45),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.radiusPill),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CleoColors.textPrimary,
          side: const BorderSide(color: CleoColors.border, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            color: CleoColors.textPrimary,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.radiusPill),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CleoColors.rust500,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          textStyle: textTheme.labelLarge?.copyWith(color: CleoColors.rust500),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CleoColors.bgElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: const BorderSide(
            color: CleoColors.borderSoft,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: const BorderSide(
            color: CleoColors.borderSoft,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: const BorderSide(color: CleoColors.honey400, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: const BorderSide(color: CleoColors.danger, width: 1.5),
        ),
        labelStyle: textTheme.bodyMedium,
        hintStyle: textTheme.bodyLarge?.copyWith(color: CleoColors.textFaint),
        helperStyle: textTheme.bodySmall,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      cardTheme: CardThemeData(
        color: CleoColors.bgElevated,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: CleoColors.bg,
        foregroundColor: CleoColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineLarge,
        iconTheme: const IconThemeData(color: CleoColors.textPrimary),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: CleoColors.bgElevated,
        selectedItemColor: CleoColors.rust500,
        unselectedItemColor: CleoColors.textFaint,
        selectedLabelStyle: textTheme.labelSmall?.copyWith(
          color: CleoColors.rust500,
        ),
        unselectedLabelStyle: textTheme.labelSmall,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: CleoColors.borderSoft,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: CleoColors.bgElevated,
        side: const BorderSide(color: CleoColors.borderSoft, width: 1.5),
        labelStyle: textTheme.titleMedium?.copyWith(
          color: CleoColors.textMuted,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusPill),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: CleoColors.ink800,
        contentTextStyle: textTheme.titleMedium?.copyWith(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: CleoColors.bgElevated,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
      ),
    );
  }
}
