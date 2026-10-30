import 'package:http/http.dart' as http;
import 'package:tp2_genshin_list_yl/models/characters_list.dart';

Future<List<Character>> getListCharacterFromApi() async {
  var url = Uri.https('genshin-db-api.vercel.app', '/api/v5/characters', {
    'query': 'names',
    'matchCategories': 'true',
    'q': '{https}',
  });

  var response = await http.get(url);
  if (response.statusCode == 200) {
    var json = response.body;
    return characterFromJson(json);
  } else {
    return [];
  }
}
