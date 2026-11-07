import 'package:mocktail/mocktail.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';

// Faux service d'API pour les tests : aucun appel réseau n'est possible
class MockApiService extends Mock implements ApiService {}
