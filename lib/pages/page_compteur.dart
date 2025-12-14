import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:flutter/material.dart';

// Page qui permet de gérer un compteur simple
// C’est un StatefulWidget car la valeur du compteur change
class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {

  // Variable d’état qui contient la valeur du compteur
  int _compteur = 0;

  @override
  Widget build(BuildContext context) {

    // Affiché dans la console à chaque reconstruction du widget
    print("Construction de la page compteur");

    return Scaffold(

      // Drawer affiché à droite de l’écran
      endDrawer: EndDrawerPerso(),

      // Barre supérieure de la page
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: const Text('Page Compteur'),
      ),

      // Corps principal de la page
      body: Center(
        // Center permet de centrer le contenu dans l’écran
        child: Container(
          margin: const EdgeInsets.all(10),

          // Permet de récupérer la largeur de l’écran
          width: MediaQuery.of(context).size.width,

          // Décoration du conteneur
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3,
            ),

            // Bordures arrondies du conteneur
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),

          // Organisation verticale des widgets
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            // Prend toute la place disponible sur l’axe vertical
            // À éviter si la colonne est dans un widget scrollable
            mainAxisSize: MainAxisSize.max,

            children: [
             
              Text(
                "Valeur :",
                style: Theme.of(context).textTheme.titleLarge,
              ),

              // Affichage de la valeur du compteur
              Text(
                "$_compteur",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              // Message d’indication pour l’utilisateur
              Text(
                "Cliquez sur le bouton en bas pour incrémenter",
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),

      // Bouton flottant permettant d’incrémenter le compteur
      floatingActionButton: FloatingActionButton(
        onPressed: () {

          // setState permet de notifier Flutter d’un changement d’état
          setState(() {
            // Incrémentation du compteur
            _compteur++;
          });

          // Affichage de la nouvelle valeur dans la console
          print("La valeur du compteur est : $_compteur");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
