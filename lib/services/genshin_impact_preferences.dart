import 'package:shared_preferences/shared_preferences.dart';

class GenshinImpactPreferences {
  GenshinImpactPreferences._();
  static final GenshinImpactPreferences instance = GenshinImpactPreferences._();

  static const _keyDarkMode = 'dark_mode';
  static const _keySortAscending = 'sort_ascending';

  // Récupère l'état du mode sombre
  Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyDarkMode) ?? false;
  }

  // Enregistre l'état du mode sombre
  Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyDarkMode, value);
  }

  // Récupère le sens du tri
  Future<bool> getSortAscending() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySortAscending) ?? true;
  }

  // Enregistre le sens du tri
  Future<void> setSortAscending(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySortAscending, value);
  }
}
