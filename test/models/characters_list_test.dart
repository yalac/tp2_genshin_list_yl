import 'package:flutter_test/flutter_test.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';

void main() {
  group('Character modèle', () {
    test('characterFromJson transforme la liste de noms en personnages', () {
      // Arrange : le JSON que le serveur renverrait
      const jsonString = '["Aether", "Albedo", "Amber"]';
      // Act
      final characters = characterFromJson(jsonString);
      // Assert
      expect(characters.length, 3);
      expect(characters.first.name, 'Aether');
      expect(characters.last.name, 'Amber');
    });

    test('characterFromJson retourne une liste vide pour un tableau vide', () {
      // Act
      final characters = characterFromJson('[]');
      // Assert
      expect(characters, isEmpty);
    });

    test(
      'characterFromJson lance une FormatException si le JSON est invalide',
      () {
        // Act + Assert
        expect(() => characterFromJson('pas du json'), throwsFormatException);
      },
    );

    test('toJson retourne le nom dans une Map', () {
      // Arrange
      final character = Character(name: 'Albedo');
      // Act
      final map = character.toJson();
      // Assert
      expect(map, {'name': 'Albedo'});
    });
  });
}
