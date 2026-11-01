class CharacterDetail {
  CharacterDetail({
    required this.id,
    required this.name,
    this.elementText,
    this.weaponText,
    this.rarity,
    this.region,
    this.affiliation,
    this.description,
    this.birthday,
    this.gender,
    this.fandomUrl,
    this.imageUrl,
  });

  final int id;
  final String name;
  final String? elementText;
  final String? weaponText;
  final int? rarity;
  final String? region;
  final String? affiliation;
  final String? description;
  final String? birthday;
  final String? gender;
  final String? fandomUrl;
  final String? imageUrl;

  factory CharacterDetail.fromJson(Map<String, dynamic> json) {
    final images = json["images"];
    final url = json["url"];

    return CharacterDetail(
      id: json["id"] as int,
      name: json["name"] ?? "Nom pas enregistré",
      elementText: json["elementText"] ?? "Element pas enregistré",
      weaponText: json["weaponText"] ?? "Arme pas enregistré",
      rarity: json["rarity"] is num ? (json["rarity"] as num).toInt() : null,
      region: json["region"] ?? "Région pas enregistré",
      affiliation: json["affiliation"] ?? "Affiliation pas enregistré",
      description: json["description"] ?? "Description pas enregistré",
      birthday: json["birthday"] ?? "Anniversaire pas enregistré",
      gender: json["gender"] ?? "Genre pas enregistré",
      fandomUrl: url is Map ? url["fandom"] : null,
      imageUrl: images is Map ? images["hoyowiki_icon"] : null,
    );
  }
}
