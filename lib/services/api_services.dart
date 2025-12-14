import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServices {
  static final ApiServices _singleton = ApiServices._internal();
  ApiServices._internal();// on cree la methode internal; c'est un consttructeur privé

  factory ApiServices() => _singleton;// factory pour retourner l'instance unique
  // methode qui va recuperer les données depuis notre api
  Future<dynamic> getData (String url) async {
    // ici on va faire l'appel a l'api
   try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        // si la reponse est OK on decode les données
        return jsonDecode(response.body);
      } else {
        // si la reponse n'est pas OK on retourne une erreur
        throw ("Erreur de chargement des données: code : ${response.statusCode}.Raison: ${response.reasonPhrase}");
    }
   }
     catch (e, stracktrace) {
      print(" $e ------- $stracktrace");
     
     }
  
  }
}
