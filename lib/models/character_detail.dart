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

  // Crée un CharacterDetail à partir du JSON reçu par l'API
  factory CharacterDetail.fromJson(Map<String, dynamic> json) {
    final images = json["images"];
    final url = json["url"];

    return CharacterDetail(
      id: json["id"] as int,
      name: (json["name"] ?? "").trim().isEmpty
          ? "Nom pas enregistré"
          : json["name"],
      elementText: (json["elementText"] ?? "").trim().isEmpty
          ? "Element pas enregistré"
          : json["elementText"],
      weaponText: (json["weaponText"] ?? "").trim().isEmpty
          ? "Arme pas enregistré"
          : json["weaponText"],
      rarity: json["rarity"] is num ? (json["rarity"] as num).toInt() : null,
      region: (json["region"] ?? "").trim().isEmpty
          ? "Région pas enregistré"
          : json["region"],
      affiliation: (json["affiliation"] ?? "").trim().isEmpty
          ? "Affiliation pas enregistré"
          : json["affiliation"],
      description: (json["description"] ?? "").trim().isEmpty
          ? "Description pas enregistré"
          : json["description"],
      birthday: (json["birthday"] ?? "").trim().isEmpty
          ? "Anniversaire pas enregistré"
          : json["birthday"],
      gender: (json["gender"] ?? "").trim().isEmpty
          ? "Genre pas enregistré"
          : json["gender"],
      fandomUrl: url is Map ? url["fandom"] : null,
      imageUrl: images is Map ? images["hoyowiki_icon"] : null,
    );
  }
}
