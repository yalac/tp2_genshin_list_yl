import 'package:mocktail/mocktail.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';

// Mock pour faire test sans aucun appel réseau
class MockApiService extends Mock implements ApiService {}
