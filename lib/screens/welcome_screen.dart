import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'categories_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Image.asset(
              'assets/images/logo/logo.png',
              width: AppTheme.logoSize,
              height: AppTheme.logoSize,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: AppTheme.logoSize,
                  height: AppTheme.logoSize,
                  color: AppTheme.primaryBlack,
                );
              },
            ),

            SizedBox(height: AppTheme.spacingLogoToTitle),

            // Título "DailyQ"
            Text(
              'DailyQ',
              style: TextStyle(
                fontSize: AppTheme.titleSize,
                color: AppTheme.primaryBlack,
                fontWeight: FontWeight.w400,
                fontFamily: 'PublicSans',
              ),
            ),

            SizedBox(height: AppTheme.spacingTitleToSubtitle),

            // Subtítulo
            Text(
              'Una pregunta. Cada día.',
              style: TextStyle(
                fontSize: AppTheme.subtitleSize,
                color: AppTheme.textDark,
                fontWeight: FontWeight.w400,
                fontFamily: 'PublicSans',
              ),
            ),

            SizedBox(height: AppTheme.spacingSubtitleToButton),

            // Botón "Empezar"
            GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CategoriesScreen()),
    );
  },
  child: Container(
    width: AppTheme.buttonWidth,
    height: AppTheme.buttonHeight,
    decoration: BoxDecoration(
      color: AppTheme.buttonBlue,
      borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
    ),
    child: Center(
      child: Text(
        'Empezar',
        style: TextStyle(
          fontSize: AppTheme.buttonTextSize,
          color: AppTheme.buttonTextWhite,
          fontWeight: FontWeight.w400,
          fontFamily: 'PublicSans',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}