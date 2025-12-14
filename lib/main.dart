import 'package:app_api_rest_boutique/pages/page_acceuil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:app_api_rest_boutique/utils/utils/app_constants.dart';
import 'package:app_api_rest_boutique/utils/utils/routeur.dart';
import 'package:app_api_rest_boutique/utils/utils/theme_perso.dart';
import 'package:flutter/material.dart';


void main() {
 
  runApp(const MonAppli());
}


// Il est Stateless car sa structure ne change pas dynamiquement
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  // La méthode build permet de construire l’interface graphique
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     
      title: AppConstants.appName,

      // Permet de supprimer le bandeau DEBUG affiché en mode développement
      debugShowCheckedModeBanner: false,

      // Définit le mode du thème (clair ou sombre)
      // Le thème s’adapte automatiquement au système d’exploitation
      themeMode: ThemeMode.system,

      // Thème utilisé lorsque le mode clair est actif
      theme: ThemePerso.modeclair,

      // Thème utilisé lorsque le mode sombre est actif
      darkTheme: ThemePerso.modesombre,

      // Route affichée au démarrage de l’application
      initialRoute: Routeur.routeInitiale,

      // Route appelée lorsqu’une route inconnue est demandée
      // Cela évite que l’application plante
      onUnknownRoute: (context) {
        return MaterialPageRoute(
          builder: (context) => const PageAcceuil(),
        );
      },

      // Définition de toutes les routes de l’application
      routes: Routeur.routes,
    );
  }
}
