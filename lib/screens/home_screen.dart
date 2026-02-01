import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'reflection_card.dart';

class HomeScreen extends StatelessWidget {
  final String selectedCategory;
  
  const HomeScreen({
    super.key,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarBackground,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'DailyQ',
          style: TextStyle(
            fontSize: AppTheme.appBarTextSize,
            color: AppTheme.appBarTextColor,
            fontWeight: FontWeight.w400,
            fontFamily: 'PublicSans',
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu, color: AppTheme.appBarTextColor),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: AppTheme.appBarTextColor),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CATEGORÍA SELECCIONADA (cambia esta línea)
            Text(
              selectedCategory.toUpperCase(),
              style: TextStyle(
                fontSize: AppTheme.categoryTextSize,
                color: AppTheme.categoryTextColor,
                fontWeight: AppTheme.categoryFontWeight,
                fontFamily: 'PublicSans',
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Text(
                '¿Cómo cambia tu percepción del tiempo cuando estás completamente inmerso en una actividad que amas?',
                style: TextStyle(
                  fontSize: AppTheme.questionTextSize,
                  color: AppTheme.questionTextColor,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'PublicSans',
                  height: AppTheme.questionLineHeight,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 60),
            Text(
              '¿Qué piensas tú?',
              style: TextStyle(
                fontSize: AppTheme.thinkTextSize,
                color: AppTheme.thinkTextColor,
                fontWeight: FontWeight.w400,
                fontFamily: 'PublicSans',
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: AppTheme.writeButtonWidth,
              height: AppTheme.writeButtonHeight,
              decoration: BoxDecoration(
                color: AppTheme.writeButtonBg,
                borderRadius: BorderRadius.circular(AppTheme.writeButtonRadius),
              ),
              child: Center(
                child: Text(
                  'Escribe aquí',
                  style: TextStyle(
                    fontSize: AppTheme.writeButtonTextSize,
                    color: AppTheme.writeButtonText,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'PublicSans',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                ReflectionCard.show(context);
              },
              child: Container(
                width: AppTheme.thinkButtonWidth,
                height: AppTheme.thinkButtonHeight,
                decoration: BoxDecoration(
                  color: AppTheme.thinkButtonBg,
                  borderRadius: BorderRadius.circular(AppTheme.thinkButtonRadius),
                ),
                child: Center(
                  child: Text(
                    'Pensar en esto',
                    style: TextStyle(
                      fontSize: AppTheme.thinkButtonTextSize,
                      color: AppTheme.thinkButtonText,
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
