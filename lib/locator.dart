import 'package:get_it/get_it.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';
import 'package:tp2_genshin_list_yl/services/genshin_impact_database.dart';
import 'package:tp2_genshin_list_yl/services/characters_api.dart';
import 'package:tp2_genshin_list_yl/services/genshin_impact_preferences.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<ApiService>(() => CharactersApi());
  getIt.registerLazySingleton<GenshinImpactDatabase>(
    () => GenshinImpactDatabase(),
  );
  getIt.registerLazySingleton<GenshinImpactPreferences>(
    () => GenshinImpactPreferences.instance,
  );
}
