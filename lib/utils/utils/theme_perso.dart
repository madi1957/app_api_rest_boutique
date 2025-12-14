import 'package:flutter/material.dart';

// Cette classe permet de définir les thèmes personnalisés de l’application
// Elle est abstraite car elle sert uniquement à regrouper des configurations
abstract class ThemePerso {

  // Thème utilisé en mode clair
  static final ThemeData modeclair = ThemeData(

    // Schéma de couleurs principal de l’application
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.white, // couleur de base utilisée pour générer le thème
      primary: Colors.lightGreen,
      secondary: Colors.orange,
      tertiary: Colors.green,
      error: Colors.red,
    ),

    
    // Permet d’utiliser les dernières normes de design de Flutter
    useMaterial3: true,

    // Personnalisation de la AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.purple,
      foregroundColor: Colors.white,
      centerTitle: true, // permet de centrer le titre
    ),

    // Définition des styles de texte utilisés dans toute l’application
    textTheme: const TextTheme(

      // Styles pour les titres principaux
      titleLarge: TextStyle(
        color: Colors.black,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),

      titleMedium: TextStyle(
        color: Colors.black87,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      titleSmall: TextStyle(
        color: Colors.black54,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),

      // Les headlines sont utilisés pour les sous-titres ou titres importants
      headlineLarge: TextStyle(
        color: Colors.black,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),

      headlineMedium: TextStyle(
        color: Colors.black87,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),

      headlineSmall: TextStyle(
        color: Colors.black54,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),

      // Les styles body sont utilisés pour le corps du texte
      bodyLarge: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.normal,
      ),

      bodyMedium: TextStyle(
        color: Colors.black87,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),

      bodySmall: TextStyle(
        color: Colors.black54,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
    ),
  );

  // Thème utilisé en mode sombre
  static final ThemeData modesombre = ThemeData(

    // Schéma de couleurs pour le mode sombre
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.black, // couleur de base du thème sombre
      primary: Colors.purple,
      secondary: Colors.orange,
      tertiary: Colors.green,
      error: Colors.red,
    ),

    // Active Material Design 3
    useMaterial3: true,

    // Personnalisation de la AppBar en mode sombre
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.pink,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),

    // Styles de texte pour le mode sombre
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),

      titleMedium: TextStyle(
        color: Colors.white70,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      titleSmall: TextStyle(
        color: Colors.white54,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),

      headlineLarge: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),

      headlineMedium: TextStyle(
        color: Colors.white70,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),

      headlineSmall: TextStyle(
        color: Colors.white54,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),

      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.normal,
      ),

      bodyMedium: TextStyle(
        color: Colors.white70,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),

      bodySmall: TextStyle(
        color: Colors.white54,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
    ),
  );
}
