import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/services/api_service.dart';

enum ListState { loading, error, success}

class CharacterProvider extends ChangeNotifier {
  final ApiService api = getIt<ApiService>();

  List<Characters> character = [];
  ListState state = ListState.loading;
  String errorMessage = "";

  List<Characters> get characters => character;
  ListState get states => state;
  String get errorMessages => errorMessage;
}