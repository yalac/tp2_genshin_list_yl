import 'package:flutter_test/flutter_test.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/utils/helper.dart';

void main() {
  group('CharacterDetail modèle', () {
    test('fromJson relit une réponse complète', () {
      // Arrange : le JSON que le serveur renverrait
      final json = getFakeDetailJson();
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
      expect(detail.fandomUrl, 'https://example.test/wiki/Albedo');
      expect(detail.imageUrl, 'https://example.test/albedo.png');
    });

    test('fromJson met un texte par défaut quand un champ manque', () {
      // Arrange : seulement l'id, tout le reste est absent
      final json = {'id': 1};
      // Act
      final detail = CharacterDetail.fromJson(json);
      // Assert
      expect(detail.id, 1);
      expect(detail.name, 'Nom pas enregistré');
      expect(detail.elementText, 'Element pas enregistré');
      expect(detail.weaponText, 'Arme pas enregistré');
      expect(detail.region, 'Région pas enregistré');
      expect(detail.affiliation, 'Affiliation pas enregistré');
      expect(detail.description, 'Description pas enregistré');
      expect(detail.birthday, 'Anniversaire pas enregistré');
      expect(detail.gender, 'Genre pas enregistré');
      // Ces champs n'ont pas de texte par défaut : ils doivent être null
      expect(detail.rarity, isNull);
      expect(detail.fandomUrl, isNull);
      expect(detail.imageUrl, isNull);
    });

    test('fromJson met la rareté à null si ce n\'est pas un nombre', () {
      // Arrange
      final json = getFakeDetailJson()..['rarity'] = 'cinq';
      // Act
      final detail = CharacterDetail.fromJson(json);
      // Assert
      expect(detail.rarity, isNull);
      expect(detail.name, 'Albedo');
    });

    test('fromJson lance une erreur si l\'id manque', () {
      // Arrange
      final json = getFakeDetailJson()..remove('id');
      // Act + Assert
      expect(() => CharacterDetail.fromJson(json), throwsA(isA<TypeError>()));
    });
  });
}
