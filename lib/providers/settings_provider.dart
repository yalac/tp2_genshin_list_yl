import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/services/genshin_impact_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider() {
    _loadData();
  }

  final GenshinImpactPreferences _preferences =
      getIt<GenshinImpactPreferences>();

  bool _isLoaded = false;
  bool _isDarkMode = false;
  bool _sortAscending = true;

  bool get isLoaded => _isLoaded;
  bool get isDarkMode => _isDarkMode;
  bool get sortAscending => _sortAscending;

  Future<void> _loadData() async {
    _isDarkMode = await _preferences.getDarkMode();
    _sortAscending = await _preferences.getSortAscending();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    notifyListeners();
    await _preferences.setDarkMode(value);
  }

  Future<void> setSortAscending(bool value) async {
    _sortAscending = value;
    notifyListeners();
    await _preferences.setSortAscending(value);
  }
}
