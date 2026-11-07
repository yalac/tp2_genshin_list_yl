import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/models/favorite.dart';

void main() {
  final detail = CharacterDetail(
    id: 10000038,
    name: 'Albedo',
    elementText: 'Géo',
    weaponText: 'Épée',
    rarity: 5,
    region: 'Mondstadt',
    affiliation: 'Chevaliers de Favonius',
    description: 'Un alchimiste.',
    birthday: '13 septembre',
    gender: 'Homme',
    fandomUrl: 'https://example.test/wiki/Albedo',
    imageUrl: 'https://example.test/albedo.png',
  );

  group('Favorite modèle', () {
    test('fromDetail copie les champs et ajoute la date du jour', () {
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
      expect(favorite.dateAdded, matches(RegExp(r'^\d{2}/\d{2}/\d{4}$')));
    });

    test('toDetail redonne un détail avec les mêmes champs', () {
      // Arrange
      final favorite = Favorite.fromDetail(detail);
      // Act
      final result = favorite.toDetail();
      // Assert
      expect(result.id, detail.id);
      expect(result.name, detail.name);
      expect(result.elementText, detail.elementText);
      expect(result.weaponText, detail.weaponText);
      expect(result.rarity, detail.rarity);
      expect(result.region, detail.region);
      expect(result.affiliation, detail.affiliation);
      expect(result.description, detail.description);
      expect(result.birthday, detail.birthday);
      expect(result.gender, detail.gender);
      expect(result.fandomUrl, detail.fandomUrl);
      expect(result.imageUrl, detail.imageUrl);
    });

    test('toMap utilise les noms de colonnes de la table SQLite', () {
      // Arrange
      final favorite = Favorite.fromDetail(detail);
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
      expect(
        map['date_added'],
        DateFormat('dd/MM/yyyy').format(DateTime.now()),
      );
    });

    test('fromMap relit ce que toMap a écrit', () {
      // Arrange
      final original = Favorite(
        id: 10000038,
        name: 'Albedo',
        elementText: 'Géo',
        weaponText: 'Épée',
        rarity: 5,
        affiliation: 'Chevaliers de Favonius',
        description: 'Un alchimiste.',
        birthday: '13 septembre',
        gender: 'Homme',
        fandomUrl: 'https://example.test/wiki/Albedo',
        imageUrl: 'https://example.test/albedo.png',
        personalNote: 'Mon préféré',
        dateAdded: '05/11/2026',
      );
      // Act
      final copy = Favorite.fromMap(original.toMap());
      // Assert
      expect(copy.id, 10000038);
      expect(copy.name, 'Albedo');
      expect(copy.rarity, 5);
      expect(copy.personalNote, 'Mon préféré');
      expect(copy.dateAdded, '05/11/2026');
    });

    test('fromMap accepte des colonnes vides (null)', () {
      // Arrange : seulement les colonnes obligatoires
      final map = {'id': 1, 'name': 'Amber', 'date_added': '01/01/2026'};
      // Act
      final favorite = Favorite.fromMap(map);
      // Assert
      expect(favorite.name, 'Amber');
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
