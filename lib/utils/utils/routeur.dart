import 'package:app_api_rest_boutique/pages/page_acceuil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:flutter/material.dart';

// Cette classe sert à centraliser toutes les routes de l’application
// Elle est abstraite car on ne crée pas d’instance de Routeur
abstract class Routeur {

  // Route affichée au démarrage de l’application
  // Les tirets (-) sont autorisés dans les noms des routes sans problème
  static const String routeInitiale = "/page-compteur";


  // WidgetBuilder permet de construire la page lorsqu’on navigue vers la route
  static final Map<String, WidgetBuilder> routes = {

    // Route vers la page du compteur
    "/page-compteur": (context) => const PageCompteur(),

    // Route vers la page d’accueil
    "/page-accueil": (context) => const PageAcceuil(),
  };
}
