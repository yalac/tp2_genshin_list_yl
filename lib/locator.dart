import 'package:get_it/get_it.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';
import 'package:tp2_genshin_list_yl/services/characters_api.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<ApiService>(() => CharactersApi());
}
