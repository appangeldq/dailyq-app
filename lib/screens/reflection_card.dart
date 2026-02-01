import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ReflectionCard extends StatelessWidget {
  const ReflectionCard({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppTheme.reflectionOverlay.withOpacity(
        AppTheme.reflectionOverlayOpacity,
      ),
      builder: (context) => const ReflectionCard(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      alignment: Alignment.center,
      child: Container(
        width: screenWidth * AppTheme.reflectionCardWidthPercent,
        height: screenHeight * AppTheme.reflectionCardHeightPercent,
        decoration: BoxDecoration(
          color: AppTheme.reflectionCardBg,
          borderRadius: BorderRadius.circular(AppTheme.reflectionCardRadius),
        ),
        child: Stack(
          children: [
            // Botón cerrar (posición exacta x:337, y:87)
            Positioned(
              top: 87,
              right: (screenWidth * 0.072) / 2, // 100% - 92.8% = 7.2% / 2
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Image.asset(
                  'assets/images/icons/icon_close.png', // Necesitas este asset
                  width: 24,
                  height: 24,
                  color: Colors.white,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.close, color: Colors.white);
                  },
                ),
              ),
            ),

            // Contenido principal
            Padding(
              padding: const EdgeInsets.only(
                top: 120, // Para dejar espacio al botón cerrar
                left: 32,
                right: 32,
                bottom: 100, // Para botones inferiores
              ),
              child: SingleChildScrollView(
                child: Text(
                  'Cuando estoy completamente inmerso en algo que amo, '
                  'el tiempo deja de ser una línea recta y se convierte en '
                  'un espacio expandido. No cuento minutos ni horas; solo '
                  'existe el flujo de la experiencia. Es curioso cómo lo que '
                  'normalmente percibimos como limitación (el tiempo) se '
                  'transforma en abundancia cuando la atención es total.\n\n'
                  'Quizás el verdadero lujo no es tener más tiempo, sino '
                  'la capacidad de sumergirse tan profundamente que el '
                  'tiempo deja de importar.',
                  style: TextStyle(
                    fontSize: AppTheme.reflectionButtonTextSize,
                    color: AppTheme.reflectionTextColor,
                    height: AppTheme.reflectionLineHeight,
                    fontFamily: 'PublicSans',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),

            // Botones inferiores
            Positioned(
              bottom: 32,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Compartir
                  _buildButton(
                    icon: Icons.share,
                    label: 'Compartir',
                    color: AppTheme.shareButtonColor,
                    onPressed: () {},
                  ),

                  // Guardar (pro)
                  _buildButton(
                    icon: Icons.bookmark_border,
                    label: 'Guardar',
                    color: AppTheme.proButtonColor,
                    onPressed: () {},
                  ),

                  // Comparar (pro)
                  _buildButton(
                    icon: Icons.compare,
                    label: 'Comparar',
                    color: AppTheme.proButtonColor,
                    onPressed: () {},
                  ),

                  // Contradicciones (pro)
                  _buildButton(
                    icon: Icons.psychology,
                    label: 'Contradicciones',
                    color: AppTheme.proButtonColor,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: color, size: AppTheme.buttonIconSize),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: AppTheme.buttonTextSize,
            color: color,
            fontFamily: 'PublicSans',
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}