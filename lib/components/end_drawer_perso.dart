import 'package:flutter/material.dart';

// Drawer personnalisé affiché à droite de l’écran
// Il est StatefulWidget pour permettre des évolutions futures
class EndDrawerPerso extends StatefulWidget {
  const EndDrawerPerso({super.key});

  @override
  State<EndDrawerPerso> createState() => _EndDrawerPersoState();
}

class _EndDrawerPersoState extends State<EndDrawerPerso> {

  @override
  Widget build(BuildContext context) {
    return Drawer(

      // ListView permet de rendre le menu scrollable si nécessaire
      child: ListView(
        children: [

          // En-tête du drawer
          SizedBox(
            height: 120,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),

              // Titre du menu
              child: const Text("Menu"),
            ),
          ),

          // Élément du menu vers la page d’accueil
          ListTile(
            leading: const Icon(Icons.home),

            // Couleur de fond de l’élément
            tileColor: Theme.of(context).colorScheme.tertiary,

            title: const Text("Accueil"),

            // Navigation vers la page d’accueil
            // Les pages précédentes sont supprimées de la pile
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-acceuil",
                (predicate) => false,
              );
            },
          ),

          // Séparateur visuel
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),

          // Élément du menu vers la page compteur
          ListTile(
            leading: const Icon(Icons.countertops),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: const Text("Compteur"),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-compteur",
                (predicate) => false,
              );
            },
          ),

          // Séparateur visuel
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),

          // Élément du menu vers la page détails du profil
          ListTile(
            leading: const Icon(Icons.person),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: const Text("Détails profil"),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-details-profil",
                (predicate) => false,
              );
            },
          ),

          // Séparateur visuel
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),

          // Élément du menu vers la page boutique
          ListTile(
            leading: const Icon(Icons.shop),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: const Text("Boutique"),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-boutique",
                (predicate) => false,
              );
            },
          ),

          // Dernier séparateur
          Divider(
            color: Theme.of(context).colorScheme.tertiary,
            thickness: 2,
          ),
        ],
      ),
    );
  }
}
