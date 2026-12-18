import 'package:flutter/material.dart';

/// Фирменные цвета NovaSteel.
class AppColors {
  AppColors._();

  static const navy = Color(0xFF152B45); // основной тёмно-синий
  static const steel = Color(0xFFE8EEF4); // светлые плашки под иконками
  static const border = Color(0xFFD6DEE7); // тонкие рамки карточек
  static const background = Color(0xFFF6F8FA); // фон экранов
  static const textMuted = Color(0xFF5B6675); // второстепенный текст
  static const error = Color(0xFFC62828);
}

/// Светлая и тёмная темы в стиле сайта NovaSteel.
class AppTheme {
  AppTheme._();

  static final light = _build(
    ColorScheme.fromSeed(seedColor: AppColors.navy).copyWith(
      primary: AppColors.navy,
      onPrimary: Colors.white,
      secondaryContainer: AppColors.steel,
      onSecondaryContainer: AppColors.navy,
      surface: Colors.white,
      onSurface: AppColors.navy,
      onSurfaceVariant: AppColors.textMuted,
      outlineVariant: AppColors.border,
      error: AppColors.error,
    ),
    AppColors.background,
  );

  static final dark = _build(
    ColorScheme.fromSeed(
      seedColor: AppColors.navy,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFA9C2DE),
      onPrimary: AppColors.navy,
      secondaryContainer: const Color(0xFF1E3550),
      onSecondaryContainer: const Color(0xFFDCE6F1),
      surface: const Color(0xFF12202F),
      onSurface: const Color(0xFFE9EEF4),
      onSurfaceVariant: const Color(0xFFA3AFBD),
      outlineVariant: const Color(0xFF2A3B4F),
      error: const Color(0xFFEF9A9A),
    ),
    const Color(0xFF0B1622),
  );

  /// Общие настройки: прямые углы, тонкие рамки, без теней.
  static ThemeData _build(ColorScheme scheme, Color background) {
    const radius = BorderRadius.all(Radius.circular(2));
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);

    return base.copyWith(
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: const RoundedRectangleBorder(borderRadius: radius),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          minimumSize: const Size(0, 48),
          side: BorderSide(color: scheme.outlineVariant),
          shape: const RoundedRectangleBorder(borderRadius: radius),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        border: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(borderRadius: radius),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      // Тёмно-синий фон и белый текст — читается и в светлой, и в тёмной теме.
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.navy,
        contentTextStyle: TextStyle(color: Colors.white, fontSize: 14),
        actionTextColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      dialogTheme: const DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      textTheme: base.textTheme.copyWith(
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
          height: 1.1,
          color: scheme.onSurface,
        ),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        titleSmall: base.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
