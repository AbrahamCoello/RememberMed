import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Tema de la aplicación con Material 3 y los colores de RecuerdaMed
class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _construir(
    ColorScheme.fromSeed(
      seedColor: AppColors.marca,
      brightness: Brightness.light,
      primary: AppColors.marcaFuerte,
      secondary: AppColors.turquesa,
      tertiary: AppColors.pospuesta,
      error: AppColors.omitida,
      surface: Colors.white,
    ),
    fondo: AppColors.fondoClaro,
    colorTitulo: AppColors.tinta,
    rellenoCampo: Colors.white,
    bordeCampo: const Color(0xFFD6E2F0),
  );

  static final ThemeData darkTheme = _construir(
    ColorScheme.fromSeed(
      seedColor: AppColors.marca,
      brightness: Brightness.dark,
      primary: AppColors.marcaClara,
      secondary: const Color(0xFF4FD1C5),
      error: const Color(0xFFFF8A8E),
      surface: AppColors.superficieOscura,
    ),
    fondo: AppColors.fondoOscuro,
    colorTitulo: Colors.white,
    rellenoCampo: const Color(0xFF1E2B3C),
    bordeCampo: const Color(0xFF2C3B50),
  );

  static ThemeData _construir(
    ColorScheme esquema, {
    required Color fondo,
    required Color colorTitulo,
    required Color rellenoCampo,
    required Color bordeCampo,
  }) {
    final redondeo12 = BorderRadius.circular(12);
    final esClaro = esquema.brightness == Brightness.light;

    return ThemeData(
      useMaterial3: true,
      colorScheme: esquema,
      scaffoldBackgroundColor: fondo,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 2,
        backgroundColor: fondo,
        surfaceTintColor: Colors.transparent,
        shadowColor: esquema.primary.withValues(alpha: 0.2),
        foregroundColor: colorTitulo,
        titleTextStyle: TextStyle(
          color: colorTitulo,
          fontSize: 21,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardTheme(
        elevation: esClaro ? 1.5 : 0,
        color: esquema.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: esquema.primary.withValues(alpha: 0.18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        clipBehavior: Clip.antiAlias,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 1,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: redondeo12),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: redondeo12),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: redondeo12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: rellenoCampo,
        border: OutlineInputBorder(
          borderRadius: redondeo12,
          borderSide: BorderSide(color: bordeCampo),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: redondeo12,
          borderSide: BorderSide(color: bordeCampo),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: redondeo12,
          borderSide: BorderSide(color: esquema.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: redondeo12,
          borderSide: BorderSide(color: esquema.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: redondeo12,
          borderSide: BorderSide(color: esquema.error, width: 2),
        ),
        prefixIconColor: esquema.primary,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 4,
        backgroundColor: esquema.primary,
        foregroundColor: esquema.onPrimary,
        extendedTextStyle:
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: esquema.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 3,
        shadowColor: esquema.primary.withValues(alpha: 0.25),
        indicatorColor:
            esquema.primary.withValues(alpha: esClaro ? 0.14 : 0.28),
        iconTheme: WidgetStateProperty.resolveWith(
          (estados) => IconThemeData(
            color: estados.contains(WidgetState.selected)
                ? esquema.primary
                : esquema.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (estados) => TextStyle(
            fontSize: 12,
            fontWeight: estados.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: estados.contains(WidgetState.selected)
                ? esquema.primary
                : esquema.onSurfaceVariant,
          ),
        ),
      ),
      tabBarTheme: TabBarTheme(
        labelColor: esquema.primary,
        unselectedLabelColor: esquema.onSurfaceVariant,
        indicatorColor: esquema.primary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
      chipTheme: ChipThemeData(
        selectedColor: esquema.primary.withValues(alpha: esClaro ? 0.16 : 0.32),
        checkmarkColor: esquema.primary,
        side: BorderSide(color: bordeCampo),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: esquema.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogTheme(
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: redondeo12),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (estados) =>
              estados.contains(WidgetState.selected) ? Colors.white : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (estados) =>
              estados.contains(WidgetState.selected) ? esquema.primary : null,
        ),
      ),
      dividerTheme: DividerThemeData(
        thickness: 1,
        space: 1,
        color: bordeCampo.withValues(alpha: 0.7),
      ),
    );
  }
}
