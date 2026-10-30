import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';
import 'package:tp2_genshin_list_yl/services/characters_api.dart';

class HomePages extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  late Future<List<Character>> charactersFuture;

  @override
  void initState() {
    super.initState();
    // L'appel à l'API est lancé UNE seule fois, à la création de l'écran
    charactersFuture = getListCharacterFromApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Listes Personnages Genshin Impact'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(color: Colors.deepPurple),
    );
  }
}
