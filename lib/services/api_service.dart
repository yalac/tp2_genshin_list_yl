import 'package:tp2_genshin_list_yl/models/characters_list.dart';

abstract class ApiService {
  Future<List<Character>> getCharacters({int page = 1, String? name});
}
