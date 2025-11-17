// RepositaBar — Arquivo: theme/app_theme.dart
// Propósito: Define o tema (cores, tipografia, botões) usados pela aplicação.
// Uso: Chamado em `main.dart` via `AppTheme.buildLightTheme()`.
import 'package:flutter/material.dart';

/// Tema customizado do RepositaBar com cores de bebidas e drinks
class AppTheme {
  // Paleta de cores - inspirada em bebidas
  static const Color primaryColor = Color(0xFFD4AF37); // Ouro (champagne/whisky)
  static const Color primaryDark = Color(0xFF8B4513); // Marrom (cerveja/whisky)
  static const Color accentColor = Color(0xFFE74C3C); // Vermelho (vinho/sangria)
  static const Color successColor = Color(0xFF27AE60); // Verde (mojito/bebidas frias)
  static const Color warningColor = Color(0xFFF39C12); // Laranja (suco/refrigerante)
  static const Color backgroundColor = Color(0xFFFAFAFA); // Branco quase puro
  static const Color cardColor = Color(0xFFFFFFFF); // Branco
  static const Color textPrimaryColor = Color(0xFF2C3E50); // Cinza escuro
  static const Color textSecondaryColor = Color(0xFF7F8C8D); // Cinza médio
  static const Color borderColor = Color(0xFFBDC3C7); // Cinza claro
  static const Color errorColor = Color(0xFFE74C3C); // Vermelho para erros
  static const Color lowStockColor = Color(0xFFE67E22); // Laranja queimado para alerta

  /// Build the light theme
  static ThemeData buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // Primary colors
      colorScheme: ColorScheme.light(
        primary: primaryColor,
        primaryContainer: primaryDark,
        secondary: accentColor,
        secondaryContainer: Color(0xFFFFEAE7),
        tertiary: successColor,
        error: errorColor,
        surface: backgroundColor,
      ),
      
      // App Bar styling
      appBarTheme: AppBarTheme(
        backgroundColor: primaryDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      
      // Scaffold background
      scaffoldBackgroundColor: backgroundColor,
      
      // Card styling
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.all(8.0),
      ),
      
      // Button styling
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryDark,
          foregroundColor: Colors.white,
          elevation: 3,
          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      
      // Text button styling
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accentColor,
          textStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      // Input decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primaryDark, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: errorColor, width: 2),
        ),
        labelStyle: TextStyle(
          color: textPrimaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: TextStyle(
          color: textSecondaryColor,
          fontSize: 14,
        ),
        prefixIconColor: primaryDark,
        suffixIconColor: primaryDark,
      ),
      
      // Text styling
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          color: textPrimaryColor,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
        headlineMedium: TextStyle(
          color: textPrimaryColor,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
        headlineSmall: TextStyle(
          color: textPrimaryColor,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
        bodyLarge: TextStyle(
          color: textPrimaryColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: TextStyle(
          color: textPrimaryColor,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: textSecondaryColor,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
      
      // Floating Action Button styling
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Icon theme
      iconTheme: IconThemeData(
        color: primaryDark,
        size: 24,
      ),
      
      // Divider theme
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 1,
        space: 16,
      ),
    );
  }
}
