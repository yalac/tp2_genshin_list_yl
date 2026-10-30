import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';

enum ListState { loading, error, success}

class CharacterProvider extends ChangeNotifier {
  final ApiService api = getIt<ApiService>();

  List<Character> _character = [];
  ListState _state = ListState.loading;
  String _errorMessage = "";

  List<Character> get character => _character;
  ListState get state => _state;
  String get errorMessage => _errorMessage;

  Future<void> load() async {
    _state = ListState.loading;
    _errorMessage = "";
    notifyListeners();

    try {
      _character = await api.getCharacters();
      _state = ListState.success; // liste vide possible : la page la gère
    } on Exception catch (e) {
      _errorMessage = e.toString();
      _state = ListState.error;
    } catch (_) {
      // Pas de connexion, délai dépassé, JSON invalide... : un seul message
      _errorMessage = 'Impossible de charger les personnages. Vérifiez votre connexion et réessayez.';
      _state = ListState.error;
    }
    notifyListeners();
  }
}