import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';

// Faux personnages utilisés par les tests
List<Character> getFakeCharacters() {
  return [
    Character(name: "Kaeya"),
    Character(name: "Albedo"),
    Character(name: "amber"),
    Character(name: "Aether"),
  ];
}

// Faux JSON d'un personnage
Map<String, dynamic> getFakeDetailJson() {
  return {
    "id": 10000038,
    "name": "Albedo",
    "elementText": "Géo",
    "weaponText": "Sword",
    "rarity": 5,
    "region": "Mondstadt",
    "affiliation": "Knights of Favonius",
    "description": "An alchemist",
    "birthday": "September 13",
    "gender": "Male",
    "images": {"hoyowiki_icon": "https://example.test/albedo.png"},
    "url": {"fandom": "https://example.test/wiki/Albedo"},
  };
}

// Faux détail d'un personnage
CharacterDetail getFakeDetail() {
  return CharacterDetail.fromJson(getFakeDetailJson());
}
