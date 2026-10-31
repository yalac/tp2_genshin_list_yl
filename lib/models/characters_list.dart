import 'dart:convert';

class Character {
  Character({required this.name});

  final String? name;

  factory Character.fromJson(String name) => Character(name: name);

  Map<String, dynamic> toJson() => {"name": name};
}

List<Character> characterFromJson(String str) {
  final List<dynamic> names = json.decode(str);

  return names.map((name) => Character.fromJson(name.toString())).toList();
}
