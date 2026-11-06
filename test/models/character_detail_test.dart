import 'package:flutter_test/flutter_test.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';

void main() {
  group('CharacterDetail modèle', () {
    test('fromJson relit une réponse complète de l\'API', () {
      // Arrange : le JSON que le serveur renverrait
      final json = {
        'id': 10000038,
        'name': 'Albedo',
        'elementText': 'Géo',
        'weaponText': 'Épée',
        'rarity': 5,
        'region': 'Mondstadt',
        'affiliation': 'Chevaliers de Favonius',
        'description': 'Un alchimiste.',
        'birthday': '13 septembre',
        'gender': 'Homme',
        'images': {'hoyowiki_icon': 'https://example.test/icon.png'},
        'url': {'fandom': 'https://example.test/wiki/Albedo'},
      };
      // Act
      final detail = CharacterDetail.fromJson(json);
      // Assert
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
      expect(detail.imageUrl, 'https://example.test/icon.png');
      expect(detail.fandomUrl, 'https://example.test/wiki/Albedo');
    });

    test('fromJson met un texte par défaut quand un champ manque', () {
      // Arrange : seulement l'id, tout le reste est absent
      final json = {'id': 1};
      // Act
      final detail = CharacterDetail.fromJson(json);
      // Assert
      expect(detail.name, 'Nom pas enregistré');
      expect(detail.weaponText, 'Arme pas enregistré');
      expect(detail.description, 'Description pas enregistré');
      // Ces champs n'ont pas de texte par défaut donc ils doivent être null
      expect(detail.rarity, isNull);
      expect(detail.imageUrl, isNull);
      expect(detail.fandomUrl, isNull);
    });

    test('fromJson met la rareté à null si ce n\'est pas un nombre', () {
      // Arrange
      final json = {'id': 1, 'rarity': 'cinq'};
      // Act
      final detail = CharacterDetail.fromJson(json);
      // Assert
      expect(detail.rarity, isNull);
    });

    test('fromJson lance une erreur si l\'id manque', () {
      // Arrange
      final json = {'name': 'Albedo'};
      // Act + Assert
      expect(() => CharacterDetail.fromJson(json), throwsA(isA<TypeError>()));
    });
  });
}
