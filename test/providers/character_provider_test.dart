import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';
import 'package:tp2_genshin_list_yl/utils/helper.dart';

import '../mocks/mock_api_service.dart';

void main() {
  late MockApiService api;

  setUp(() async {
    await getIt.reset();
    api = MockApiService();
    getIt.registerSingleton<ApiService>(api);
  });

  group('CharacterProvider', () {
    test('charge les personnages du faux service', () async {
      // Arrange
      when(() => api.getCharacters())
          .thenAnswer((_) async => getFakeCharacters());
      // Act
      final provider = CharacterProvider();
      await Future<void>.delayed(Duration.zero);
      // Assert
      expect(provider.state, ListState.success);
      expect(provider.errorMessage, isEmpty);
      expect(provider.character.length, 4);
      expect(provider.character[0].name, 'Kaeya');
      expect(provider.character[1].name, 'Albedo');
      expect(provider.character[2].name, 'amber');
      expect(provider.character[3].name, 'Aether');
    });

    test('passe en erreur quand le service échoue', () async {
      // Arrange
      when(() => api.getCharacters())
          .thenAnswer((_) async => throw Exception('Serveur indisponible'));
      // Act
      final provider = CharacterProvider();
      await Future<void>.delayed(Duration.zero);
      // Assert
      expect(provider.state, ListState.error);
      expect(provider.errorMessage, contains('Serveur indisponible'));
      expect(provider.character, isEmpty);
    });
  });
}
