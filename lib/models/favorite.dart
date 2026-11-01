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
    dateAdded: DateFormat("dd/MM/yyyy").format(DateTime.now()),
  );
}
