import 'package:flutter/material.dart';

class AppColors {
  // Substituímos o Azul por um Verde elegante (padrão financeiro)
  static const Color green = Color(0xFF2E7D32);
  static const Color white = Color(0xFFFFFFFF);
  // Mantivemos o vermelho para despesas
  static const Color red = Color(0xFFD32F2F);
}

// Light Theme
final ThemeData appLightTheme = _buildTheme(Brightness.light);

// Dark Theme
final ThemeData appDarkTheme = _buildTheme(Brightness.dark);

// Função que monta os dois temas
ThemeData _buildTheme(Brightness brightness) {
  // Cria o esquema de cores usando o Verde como cor principal (seed)
  // e o Vermelho como cor secundária.
  final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.green,
    brightness: brightness,
    secondary: AppColors.red,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,

    // CORREÇÃO MATERIAL 3: Usando 'surface' no lugar de 'background'
    scaffoldBackgroundColor: colorScheme.surface,

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.green,
      foregroundColor: AppColors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.green,
        foregroundColor: AppColors.white,
      ),
    ),

    textTheme: TextTheme(
      // CORREÇÃO MATERIAL 3: Usando 'onSurface' no lugar de 'onBackground'
      headlineLarge: TextStyle(color: colorScheme.onSurface),
      headlineMedium: TextStyle(color: colorScheme.onSurface),
      titleLarge: TextStyle(color: colorScheme.onSurface),
      bodyLarge: TextStyle(color: colorScheme.onSurface),
      bodyMedium: TextStyle(color: colorScheme.onSurface),
      labelLarge: TextStyle(color: colorScheme.onPrimary),
    ),
  );
}