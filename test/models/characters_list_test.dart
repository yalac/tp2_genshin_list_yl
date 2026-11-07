import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';
import 'package:tp2_genshin_list_yl/utils/helper.dart';

void main() {
  group('Character modèle', () {
    test('characterFromJson lit la liste de noms', () {
      // Arrange : le JSON que le serveur renverrait
      final names = getFakeCharacters().map((c) => c.name).toList();
      final jsonString = jsonEncode(names);
      // Act
      final characters = characterFromJson(jsonString);
      // Assert
      expect(characters.length, 4);
      expect(characters[0].name, 'Kaeya');
      expect(characters[1].name, 'Albedo');
      expect(characters[2].name, 'amber');
      expect(characters[3].name, 'Aether');
    });

    test('characterFromJson retourne une liste vide pour un tableau vide', () {
      // Act
      final characters = characterFromJson('[]');
      // Assert
      expect(characters, isEmpty);
    });

    test('characterFromJson lance une erreur si le JSON est invalide', () {
      // Act + Assert
      expect(() => characterFromJson('pas du json'), throwsFormatException);
    });

    test('fromJson crée un personnage à partir du nom', () {
      // Act
      final character = Character.fromJson('Albedo');
      // Assert
      expect(character.name, 'Albedo');
    });

    test('toJson retourne le nom dans une Map', () {
      // Act
      final map = Character(name: 'Albedo').toJson();
      // Assert
      expect(map, {'name': 'Albedo'});
    });
  });
}
