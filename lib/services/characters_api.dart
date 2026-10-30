import 'package:http/http.dart' as http;
import 'package:tp2_genshin_list_yl/models/characters_list.dart';

Future<List<Character>> getCharacterFromApi() async {
  var url = Uri.http('genshin.jmp.blue', '/characters/all', {'q': '{http}'});

  var response = await http.get(url);
  if (response.statusCode == 200) {
    var json = response.body;
    return characterFromJson(json);
  } else {
    return [];
  }
}