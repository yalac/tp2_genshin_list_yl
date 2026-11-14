import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart'; // -> pour le ListState
import 'package:tp2_genshin_list_yl/services/api_service.dart';

class CharacterDetailProvider extends ChangeNotifier {
  CharacterDetailProvider();

  // Character dans la base déjà connu
  CharacterDetailProvider.fromDetail(CharacterDetail detail) {
    _detail = detail;
    _state = ListState.success;
  }

  // Récupérer les détails du personnage
  final ApiService api = getIt<ApiService>();

  CharacterDetail? _detail;
  ListState _state = ListState.loading;
  String _errorMessage = "";

  CharacterDetail? get detail => _detail;
  ListState get state => _state;
  String get errorMessage => _errorMessage;

  // Charge les détails d'un personnage à partir de son nom
  Future<void> load(String name) async {
    _state = ListState.loading;
    _errorMessage = "";
    notifyListeners();

    try {
      _detail = await api.getCharacterDetail(name);
      _state = ListState.success;
    } on Exception catch (e) {
      _errorMessage = e.toString();
      _state = ListState.error;
    } catch (_) {
      _errorMessage = 'Impossible de charger les personnages. Vérifiez votre connexion et réessayez.';
      _state = ListState.error;
    }
    notifyListeners();
  }
}
