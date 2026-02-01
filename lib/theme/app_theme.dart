import 'package:flutter/material.dart';

class AppTheme {
  // ========== COLORES GENERALES ==========
  static const Color primaryBlack = Color(0xFF0A0A0A);
  static const Color backgroundGray = Color(0xFFE8E8E8);
  static const Color buttonBlue = Color(0xFF5A6D7C);
  static const Color buttonTextWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2E2E2E);

  // ========== WELCOME SCREEN ==========
  static const double logoSize = 360.0;
  static const double titleSize = 20.0;
  static const double subtitleSize = 16.0;
  static const double buttonTextSize = 16.0;
  static const double buttonWidth = 326.0;
  static const double buttonHeight = 48.0;
  static const double buttonRadius = 18.0;
  static const double spacingLogoToTitle = 32.0;
  static const double spacingTitleToSubtitle = 48.0;
  static const double spacingSubtitleToButton = 48.0;

  // ========== HOME SCREEN ==========
  // AppBar
  static const Color appBarBackground = Color(0xFFFFFFFF);
  static const Color appBarTextColor = Color(0xFF7A7A7A);
  static const double appBarTextSize = 14.0;

  // Categoría
  static const Color categoryTextColor = Color(0xFFFFFFFF);
  static const double categoryTextSize = 16.0;
  static const FontWeight categoryFontWeight = FontWeight.w400;

  // Pregunta
  static const Color questionTextColor = Color(0xFFA0A0A0);
  static const double questionTextSize = 32.0;
  static const double questionLineHeight = 1.25;

  // Texto "¿Qué piensas tú?"
  static const Color thinkTextColor = Color(0xFF7A7A7A);
  static const double thinkTextSize = 20.0;

  // Botón "Escribe aquí"
  static const Color writeButtonBg = Color(0xFFD9D9D9);
  static const Color writeButtonText = Color(0xFFFFFFFF);
  static const double writeButtonWidth = 326.0;
  static const double writeButtonHeight = 32.0;
  static const double writeButtonRadius = 18.0;
  static const double writeButtonTextSize = 16.0;

  // Botón "Pensar en esto"
  static const Color thinkButtonBg = Color(0xFF7A7A7A);
  static const Color thinkButtonText = Color(0xFFFFFFFF);
  static const double thinkButtonWidth = 326.0;
  static const double thinkButtonHeight = 48.0;
  static const double thinkButtonRadius = 18.0;
  static const double thinkButtonTextSize = 16.0;

// ========== CATEGORIES SCREEN ==========
  static const Color categoriesAppBarBg = Color(0xFFFFFFFF);
  static const Color categoriesAppBarText = Color(0xFF7A7A7A);
  static const double categoriesAppBarTextSize = 14.0;
  static const Color categoriesTitleColor = Color(0xFF0A0A0A);
  static const double categoriesTitleSize = 20.0;
  static const Color categoryButtonBg = Color(0xFFD9D9D9);
  static const Color categoryButtonText = Color(0xFF7A7A7A);
  static const double categoryButtonWidth = 326.0;
  static const double categoryButtonHeight = 48.0;
  static const double categoryButtonTextSize = 16.0;
  static const Color categoriesFooterColor = Color(0xFF7A7A7A);
  static const double categoriesFooterSize = 14.0;
  static const Color continueButtonBg = Color(0xFFD9D9D9);
  static const Color continueButtonText = Color(0xFF7A7A7A);
  static const double continueButtonWidth = 326.0;
  static const double continueButtonHeight = 32.0;
  static const double continueButtonRadius = 18.0;
  static const double continueButtonTextSize = 14.0;

    // ========== REFLECTION CARD ==========
  // Overlay
  static const Color reflectionOverlay = Color(0xFF5A6D7C); // #5A6D7C
  static const double reflectionOverlayOpacity = 0.75; // 75%

  // Card contenedor
  static const Color reflectionCardBg = Color(0xFF5A6D7C); // #5A6D7C
  static const double reflectionCardWidthPercent = 0.928; // 92.8%
  static const double reflectionCardHeightPercent = 0.86; // 86%
  static const double reflectionCardRadius = 18.0;

  // Contenido
  static const Color reflectionTextColor = Color(0xFFFFFFFF); // #FFFFFF
  static const double reflectionTextSize = 16.0;
  static const double reflectionLineHeight = 1.6; // 160%

  // Botones
  static const Color shareButtonColor = Color(0xFF7A7A7A); // #7A7A7A
  static const Color proButtonColor = Color(0xFFFFFFFF); // #FFFFFF
  static const double buttonIconSize = 24.0;
  static const double reflectionButtonTextSize = 12.0;

  // ========== TEMA COMPLETO ==========
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: backgroundGray,
      fontFamily: 'PublicSans',
      appBarTheme: const AppBarTheme(
        backgroundColor: appBarBackground,
        elevation: 0,
      ),
    );
  }
}