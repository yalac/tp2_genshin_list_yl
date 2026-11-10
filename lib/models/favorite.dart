import 'package:intl/intl.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';

class Favorite {
  Favorite({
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
    this.personalNote,
    required this.dateAdded,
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
  final String? personalNote;
  final String dateAdded;

  // Créer favoris a partir du détail
  factory Favorite.fromDetail(CharacterDetail detail) => Favorite(
    id: detail.id,
    name: detail.name,
    elementText: detail.elementText,
    weaponText: detail.weaponText,
    rarity: detail.rarity,
    region: detail.region,
    affiliation: detail.affiliation,
    description: detail.description,
    birthday: detail.birthday,
    gender: detail.gender,
    fandomUrl: detail.fandomUrl,
    imageUrl: detail.imageUrl,
    dateAdded: DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()),
  );

  // Permet de récupérer un Charactère détail
  CharacterDetail toDetail() => CharacterDetail(
    id: id,
    name: name,
    elementText: elementText,
    weaponText: weaponText,
    rarity: rarity,
    region: region,
    affiliation: affiliation,
    description: description,
    birthday: birthday,
    gender: gender,
    fandomUrl: fandomUrl,
    imageUrl: imageUrl,
  );

  // Pour SQLite
  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "element_text": elementText,
    "weapon_text": weaponText,
    "rarity": rarity,
    "region": region,
    "affiliation": affiliation,
    "description": description,
    "birthday": birthday,
    "gender": gender,
    "fandom_url": fandomUrl,
    "image_url": imageUrl,
    "personal_note": personalNote,
    "date_added": dateAdded,
  };

  factory Favorite.fromMap(Map<String, dynamic> map) => Favorite(
    id: map["id"] as int,
    name: map["name"] as String,
    elementText: map["element_text"] as String?,
    weaponText: map["weapon_text"] as String?,
    rarity: map["rarity"] as int?,
    region: map["region"] as String?,
    affiliation: map["affiliation"] as String?,
    description: map["description"] as String?,
    birthday: map["birthday"] as String?,
    gender: map["gender"] as String?,
    fandomUrl: map["fandom_url"] as String?,
    imageUrl: map["image_url"] as String?,
    personalNote: map["personal_note"] as String?,
    dateAdded: map["date_added"] as String,
  );
}
