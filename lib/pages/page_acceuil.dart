import 'dart:convert';

import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:app_api_rest_boutique/services/api_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Page d’accueil de l’application
// C’est un StatefulWidget car les données affichées changent
class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {

  // Liste qui va contenir les données récupérées depuis l’API
  List<Map<String, dynamic>> data = [];

  // Variable qui permet de savoir si les données sont en cours de chargement
  bool _isLoading = false;

  // Deuxième méthode fondamentale d’un StatefulWidget
  // Elle s’exécute une seule fois lors de la création de l’état
  @override
  void initState() {
    super.initState();

    // Création d’une instance du service API
    ApiServices apiServices = ApiServices();

    // On indique que le chargement commence
    _isLoading = true;

    // Appel de l’API pour récupérer les données
    // then() est utilisé car la méthode est asynchrone
    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((result) {

      // Affichage du résultat dans la console pour le débogage
      print(jsonEncode(result));

      // Mise à jour de l’interface après la récupération des données
      setState(() {
        // Le chargement est terminé
        _isLoading = false;

        // Conversion du résultat en liste de Map
        data = List<Map<String, dynamic>>.from(result);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Drawer affiché à droite de l’écran
      endDrawer: EndDrawerPerso(),

      // Barre supérieure de l’application
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: const Text("Page Accueil"),
      ),

      // Corps principal de la page
      body: Center(
        child: SafeArea(
          bottom: true,
          child: Container(
            margin: const EdgeInsets.all(10),
            width: MediaQuery.of(context).size.width,

            // Décoration du conteneur principal
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(10),
            ),

            // Si les données sont en cours de chargement
            child: _isLoading
                ? const CircularProgressIndicator()

                // Si les données sont chargées
                : ((data.isNotEmpty)

                    // Affichage de la liste des utilisateurs
                    ? ListView.separated(
                        itemBuilder: (context, index) {
                          return ListTile(

                            // Image de profil générée dynamiquement
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?img=${data[index]["id"]}",
                              ),
                              radius: 30,
                            ),

                            // Nom de l’utilisateur
                            title: Text(data[index]["name"]),

                            // Email de l’utilisateur
                            subtitle: Text(data[index]["email"]),
                          );
                        },

                        // Séparateur entre les éléments de la liste
                        separatorBuilder: (context, index) {
                          return Divider(
                            color: Theme.of(context).colorScheme.tertiary,
                            thickness: 4,
                          );
                        },

                        // Nombre d’éléments dans la liste
                        itemCount: data.length,
                      )

                    // Message affiché si la liste est vide
                    : Text(
                        "Liste vide !",
                        style: Theme.of(context).textTheme.headlineMedium,
                      )),
          ),
        ),
      ),
    );
  }
}
