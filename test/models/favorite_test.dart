import 'package:flutter_test/flutter_test.dart';
import 'package:tp2_genshin_list_yl/models/favorite.dart';
import 'package:tp2_genshin_list_yl/utils/helper.dart';

void main() {
  group('Favorite modèle', () {
    test('fromDetail copie tous les champs et ajoute la date du jour', () {
      // Arrange
      final detail = getFakeDetail();
      // Act
      final favorite = Favorite.fromDetail(detail);
      // Assert
      expect(favorite.id, 10000038);
      expect(favorite.name, 'Albedo');
      expect(favorite.elementText, 'Géo');
      expect(favorite.weaponText, 'Épée');
      expect(favorite.rarity, 5);
      expect(favorite.region, 'Mondstadt');
      expect(favorite.affiliation, 'Chevaliers de Favonius');
      expect(favorite.description, 'Un alchimiste.');
      expect(favorite.birthday, '13 septembre');
      expect(favorite.gender, 'Homme');
      expect(favorite.fandomUrl, 'https://example.test/wiki/Albedo');
      expect(favorite.imageUrl, 'https://example.test/albedo.png');
      expect(favorite.personalNote, isNull);
      expect(
        favorite.dateAdded,
        matches(RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$')),
      );
    });

    test('toDetail redonne un détail avec les mêmes champs', () {
      // Arrange
      final favorite = Favorite.fromDetail(getFakeDetail());
      // Act
      final detail = favorite.toDetail();
      // Assert : tous les champs
      expect(detail.id, 10000038);
      expect(detail.name, 'Albedo');
      expect(detail.elementText, 'Géo');
      expect(detail.weaponText, 'Épée');
      expect(detail.rarity, 5);
      expect(detail.region, 'Mondstadt');
      expect(detail.affiliation, 'Chevaliers de Favonius');
      expect(detail.description, 'Un alchimiste.');
      expect(detail.birthday, '13 septembre');
      expect(detail.gender, 'Homme');
      expect(detail.fandomUrl, 'https://example.test/wiki/Albedo');
      expect(detail.imageUrl, 'https://example.test/albedo.png');
    });

    test('toMap utilise les noms de colonnes de la table SQLite', () {
      // Arrange
      final favorite = Favorite.fromDetail(getFakeDetail());
      // Act
      final map = favorite.toMap();
      // Assert
      expect(map['id'], 10000038);
      expect(map['name'], 'Albedo');
      expect(map['element_text'], 'Géo');
      expect(map['weapon_text'], 'Épée');
      expect(map['rarity'], 5);
      expect(map['region'], 'Mondstadt');
      expect(map['affiliation'], 'Chevaliers de Favonius');
      expect(map['description'], 'Un alchimiste.');
      expect(map['birthday'], '13 septembre');
      expect(map['gender'], 'Homme');
      expect(map['fandom_url'], 'https://example.test/wiki/Albedo');
      expect(map['image_url'], 'https://example.test/albedo.png');
      expect(map['personal_note'], isNull);
      expect(map['date_added'], favorite.dateAdded);
    });

    test('fromMap relit ce que toMap a écrit', () {
      // Arrange
      final map = {
        'id': 10000038,
        'name': 'Albedo',
        'element_text': 'Géo',
        'weapon_text': 'Épée',
        'rarity': 5,
        'region': 'Mondstadt',
        'affiliation': 'Chevaliers de Favonius',
        'description': 'Un alchimiste.',
        'birthday': '13 septembre',
        'gender': 'Homme',
        'fandom_url': 'https://example.test/wiki/Albedo',
        'image_url': 'https://example.test/albedo.png',
        'personal_note': 'Mon préféré',
        'date_added': '2026-11-09 21:50:00',
      };
      // Act
      final favorite = Favorite.fromMap(map);
      // Assert
      expect(favorite.id, 10000038);
      expect(favorite.name, 'Albedo');
      expect(favorite.elementText, 'Géo');
      expect(favorite.weaponText, 'Épée');
      expect(favorite.rarity, 5);
      expect(favorite.region, 'Mondstadt');
      expect(favorite.affiliation, 'Chevaliers de Favonius');
      expect(favorite.description, 'Un alchimiste.');
      expect(favorite.birthday, '13 septembre');
      expect(favorite.gender, 'Homme');
      expect(favorite.fandomUrl, 'https://example.test/wiki/Albedo');
      expect(favorite.imageUrl, 'https://example.test/albedo.png');
      expect(favorite.personalNote, 'Mon préféré');
      expect(favorite.dateAdded, '2026-11-09 21:50:00');
    });

    test('fromMap accepte des colonnes vides (null)', () {
      // Arrange : seulement les colonnes obligatoires
      final map = {
        'id': 1,
        'name': 'Amber',
        'date_added': '2026-11-09 21:50:00',
      };
      // Act
      final favorite = Favorite.fromMap(map);
      // Assert
      expect(favorite.id, 1);
      expect(favorite.name, 'Amber');
      expect(favorite.dateAdded, '2026-11-09 21:50:00');
      expect(favorite.elementText, isNull);
      expect(favorite.weaponText, isNull);
      expect(favorite.rarity, isNull);
      expect(favorite.region, isNull);
      expect(favorite.affiliation, isNull);
      expect(favorite.description, isNull);
      expect(favorite.birthday, isNull);
      expect(favorite.gender, isNull);
      expect(favorite.fandomUrl, isNull);
      expect(favorite.imageUrl, isNull);
      expect(favorite.personalNote, isNull);
    });
  });
}
