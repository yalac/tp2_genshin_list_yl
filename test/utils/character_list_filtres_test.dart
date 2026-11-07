import 'package:flutter_test/flutter_test.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';
import 'package:tp2_genshin_list_yl/utils/character_list_filtres.dart';
import 'package:tp2_genshin_list_yl/utils/helper.dart';

void main() {
  // Pour comparer facilement les noms
  List<String?> names(List<Character> list) => list.map((c) => c.name).toList();

  group('filterCharactersByName', () {
    test('garde les noms qui contiennent le texte', () {
      // Arrange
      final characters = getFakeCharacters();
      // Act
      final result = filterCharactersByName(characters, 'AE');
      // Assert
      expect(names(result), ['Kaeya', 'Aether']);
    });
  });

  group('sortCharactersByName', () {
    test('trie de A à Z', () {
      // Act
      final result = sortCharactersByName(getFakeCharacters());
      // Assert
      expect(names(result), ['Aether', 'Albedo', 'amber', 'Kaeya']);
    });

    test('trie de Z à A', () {
      // Act
      final result = sortCharactersByName(
        getFakeCharacters(),
        ascending: false,
      );
      // Assert
      expect(names(result), ['Kaeya', 'amber', 'Albedo', 'Aether']);
    });
  });
}
