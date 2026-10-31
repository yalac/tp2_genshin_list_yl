class CharacterDetail {
  CharacterDetail({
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
      name: json["name"] ?? "Nom pas enregistré",
      elementText: json["elementText"],
      weaponText: json["weaponText"],
      rarity: json["rarity"] is num ? (json["rarity"] as num).toInt() : null,
      region: json["region"],
      affiliation: json["affiliation"],
      description: json["description"],
      birthday: json["birthday"],
      gender: json["gender"],
      fandomUrl: url is Map ? url["fandom"] : null,
      imageUrl: images is Map ? (images["portrait"] ?? images["card"]) : null,
    );
  }
}
