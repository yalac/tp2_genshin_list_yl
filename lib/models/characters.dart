import 'dart:convert';

List<Character> characterFromJson(String str) =>
    List<Character>.from(json.decode(str).map((x) => Character.fromJson(x)));

String characterToJson(List<Character> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Character {
  Character({
    this.id,
    required this.nom,
    this.arme,
    this.nation,
    this.affiliation,
    this.rarete,
    this.description,
    this.image,
    this.portrait,
  });

  final String? id;
  final String? nom;
  final String? arme;
  final String? nation;
  final String? affiliation;
  final int? rarete;
  final String? description;
  final String? image;
  final String? portrait;

  factory Character.fromJson(Map<String, dynamic> json) => Character(
    id: json["id"],
    nom: json["nom"],
    arme: json["arme"],
    nation: json["nation"],
    affiliation: json["affiliation"],
    rarete: json["rarete"],
    description: json["description"],
    image: json["image"],
    portrait: json["portrait"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nom": nom,
    "arme": arme,
    "nation": nation,
    "affiliation": affiliation,
    "rarete": rarete,
    "description": description,
    "image": image,
    "portrait": portrait,
  };
}
