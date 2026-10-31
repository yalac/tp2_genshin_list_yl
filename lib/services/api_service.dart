import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';

abstract class ApiService {
  // Liste des noms des personnages
  Future<List<Character>> getCharacters();

  // Detail d'un personnage dont le nom est en paramètre
  Future<CharacterDetail> getCharacterDetail(String name);
}
