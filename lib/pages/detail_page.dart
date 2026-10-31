import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_detail_provider.dart';

class DetailPage extends StatefulWidget {
  const new({super.key, required this.name});

  final String name;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Détail de ${widget.name}"),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Container(
        color: Colors.deepPurple,
        width: double.infinity,
        child: Consumer<CharacterDetailProvider>(
          builder: (context, characterDetailProvider, child) {
            // 1. Chargement de la page
            // 2. Erreur avec bouton pour réessayer
            // 3. réussi et affiche le détail d'un personnage
            return SingleChildScrollView();
          },
        ),
      ),
    );
  }
}
