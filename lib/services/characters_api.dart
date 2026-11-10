import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';

class CharactersApi implements ApiService {
  CharactersApi({http.Client? client}) : client = client ?? http.Client();

  final http.Client client;

  @override
  // avoir la liste des noms des personnages
  Future<List<Character>> getCharacters() async {
    final url = Uri.https('genshin-db-api.vercel.app', '/api/v5/characters', {
      'query': 'names',
      'matchCategories': 'true',
    });

    var response = await client
        .get(url)
        .timeout(
          Duration(seconds: 15),
          onTimeout: () =>
              throw Exception("Erreur, le serveur met trop de temp à répondre"),
        );
    if (response.statusCode == 200) {
      return characterFromJson(response.body);
    } else {
      throw Exception(
        "Le serveur a répondu avec une erreur (code ${response.statusCode})",
      );
    }
  }

  // avoir le detail d'un personnage a partir du nom mis en parametre
  Future<CharacterDetail> getCharacterDetail(String name) async {
    final url = Uri.https('genshin-db-api.vercel.app', '/api/v5/characters', {
      'query': name,
      'resultLanguage': 'French',
    });

    // eviter qu'une requete sans reponse reste en chargement
    var response = await client
        .get(url)
        .timeout(
          Duration(seconds: 15),
          onTimeout: () =>
              throw Exception("Erreur, le serveur met rrop de temp à répondre"),
        );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data is Map<String, dynamic>) {
        return CharacterDetail.fromJson(data);
      }
      throw Exception("Personnage introuvable");
    } else {
      throw Exception(
        "Le serveur a répondu avec une erreur (code ${response.statusCode})",
      );
    }
  }
}
