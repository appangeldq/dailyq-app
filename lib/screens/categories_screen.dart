import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String _selectedCategory = 'Tecnología & Humanidad';

  final List<String> _categories = [
    'Tecnología & Humanidad',
    'Tiempo',
    'Decisiones',
    'Creatividad',
    'Poder',
    'Futuro',
  ];

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _navigateToHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(selectedCategory: _selectedCategory),
      ),
      (route) => false, // Elimina todas las pantallas anteriores
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGray,
      appBar: AppBar(
        backgroundColor: AppTheme.categoriesAppBarBg,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Categorías',
          style: TextStyle(
            fontSize: AppTheme.categoriesAppBarTextSize,
            color: AppTheme.categoriesAppBarText,
            fontWeight: FontWeight.w400,
            fontFamily: 'PublicSans',
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Sobre qué te gustaría pensar hoy?',
              style: TextStyle(
                fontSize: AppTheme.categoriesTitleSize,
                color: AppTheme.categoriesTitleColor,
                fontWeight: FontWeight.w400,
                fontFamily: 'PublicSans',
              ),
            ),
            const SizedBox(height: 40),
            Column(
              children: _categories.map((category) {
                final isSelected = category == _selectedCategory;
                return GestureDetector(
                  onTap: () => _selectCategory(category),
                  child: Container(
                    width: AppTheme.categoryButtonWidth,
                    height: AppTheme.categoryButtonHeight,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.buttonBlue // Color azul cuando seleccionado
                          : AppTheme.categoryButtonBg, // Gris cuando no
                    ),
                    child: Center(
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: AppTheme.categoryButtonTextSize,
                          color: isSelected
                              ? AppTheme.buttonTextWhite // Blanco cuando seleccionado
                              : AppTheme.categoryButtonText, // Gris cuando no
                          fontWeight: FontWeight.w400,
                          fontFamily: 'PublicSans',
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
            Text(
              'Puedes cambiar esto cuando quieras',
              style: TextStyle(
                fontSize: AppTheme.categoriesFooterSize,
                color: AppTheme.categoriesFooterColor,
                fontWeight: FontWeight.w400,
                fontFamily: 'PublicSans',
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _navigateToHome,
              child: Container(
                width: AppTheme.continueButtonWidth,
                height: AppTheme.continueButtonHeight,
                decoration: BoxDecoration(
                  color: AppTheme.continueButtonBg,
                  borderRadius:
                      BorderRadius.circular(AppTheme.continueButtonRadius),
                ),
                child: Center(
                  child: Text(
                    'Continuar',
                    style: TextStyle(
                      fontSize: AppTheme.continueButtonTextSize,
                      color: AppTheme.continueButtonText,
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