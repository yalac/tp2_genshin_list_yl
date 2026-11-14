import 'dart:convert';

class Character {
  Character({required this.name});

  final String? name;

  // Crée un personnage à partir du nom
  factory Character.fromJson(String name) => Character(name: name);

  // Convertit le personnage en élément JSON
  Map<String, dynamic> toJson() => {"name": name};
}

// Convertit le JSON en une liste de personnages.
List<Character> characterFromJson(String str) {
  final List<dynamic> names = json.decode(str);

  return names.map((name) => Character.fromJson(name.toString())).toList();
}
