import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/models/favorite.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart'; // -> pour le ListState
import 'package:tp2_genshin_list_yl/services/api_service.dart';
import 'package:tp2_genshin_list_yl/services/genshin_impact_database.dart';

class FavoriteProvider extends ChangeNotifier {
  FavoriteProvider() {
    load();
  }
  // Service avec get_it
  final GenshinImpactDatabase _database = getIt<GenshinImpactDatabase>();
  final ApiService _api = getIt<ApiService>();
  final Set<String> _pending = {};
  List<Favorite> _favorites = [];
  ListState _state = ListState.loading;
  String _errorMessage = "";
  List<Favorite> get favorites => _favorites;
  ListState get state => _state;
  String get errorMessage => _errorMessage;

  bool isFavorite(int id) {
    return _favorites.any((favorite) => favorite.id == id);
  }

  bool isFavoriteName(String name) {
    return _favorites.any((favorite) => favorite.name == name);
  }

  bool isPending(String name) {
    return _pending.contains(name);
  }

  Future<void> load() async {
    _state = ListState.loading;
    _errorMessage = '';
    notifyListeners();
    await _updateDatabase();
  }

  Future<void> toggle(CharacterDetail character) async {
    if (isFavorite(character.id)) {
      await remove(character.id);
    } else {
      await add(Favorite.fromDetail(character));
    }
  }

  Future<bool> toggleByName(String name) async {
    final matches = _favorites.where((favorite) => favorite.name == name);
    if (matches.isNotEmpty) {
      await remove(matches.first.id);
      return true;
    }

    _pending.add(name);
    notifyListeners();
    try {
      final detail = await _api.getCharacterDetail(name);
      if (!isFavorite(detail.id)) {
        await add(Favorite.fromDetail(detail));
      }
      return true;
    } catch (_) {
      return false;
    } finally {
      _pending.remove(name);
      notifyListeners();
    }
  }

  Future<void> add(Favorite favorite) async {
    await _updateDatabase(() => _database.insert(favorite));
  }

  Future<void> remove(int id) async {
    _favorites = _favorites.where((favorite) => favorite.id != id).toList();
    notifyListeners();
    await _updateDatabase(() => _database.delete(id));
  }

  Future<void> restore(Favorite favorite) async {
    await add(favorite);
  }

  Future<void> updateNote(int id, String note) {
    final text = note.trim();
    return _updateDatabase(
      () => _database.updateNote(id, text.isEmpty ? null : text),
    );
  }

  Future<void> _updateDatabase([Future<void> Function()? action]) async {
    try {
      if (action != null) {
        await action();
      }
      _favorites = await _database.getAll();
      _state = ListState.success;
    } catch (_) {
      _errorMessage = "Impossible de lire ou modifier les favoris";
      _state = ListState.error;
    }
    notifyListeners();
  }
}
