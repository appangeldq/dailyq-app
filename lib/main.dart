import 'package:flutter/material.dart';

void main() {
  runApp(const DailyQApp());
}

class DailyQApp extends StatelessWidget {
  const DailyQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DailyQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.black,
        fontFamily: 'Inter', // Cambiaremos por tu fuente
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'DailyQ',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w300,
            letterSpacing: 2.0,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings, color: Colors.black54),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Espacio en blanco (aire)
            const SizedBox(height: 40),
            
            // Contenedor de la pregunta
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: const Text(
                '¿Qué pequeña verdad descubriste hoy que ayer ignorabas?',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black87,
                  fontWeight: FontWeight.w300,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            
            // Más espacio
            const SizedBox(height: 60),
            
            // Categoría
            Text(
              'AUTOCONOCIMIENTO',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
                letterSpacing: 1.5,
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Botón minimalista
            ElevatedButton(
              onPressed: () {
                // Acción al reflexionar
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                  side: const BorderSide(color: Colors.black12, width: 1),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 48,
                  vertical: 16,
                ),
              ),
              child: const Text(
                'REFLEXIONAR',
                style: TextStyle(
                  letterSpacing: 1.5,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}