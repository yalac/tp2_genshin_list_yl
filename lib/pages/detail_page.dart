import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_detail_provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart'; // -> utilisation du ListState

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
            if (characterDetailProvider.state == ListState.loading) {
              return Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            // 2. Erreur avec bouton pour réessayer
            if (characterDetailProvider.state == ListState.error) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      characterDetailProvider.errorMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () => context.read<CharacterDetailProvider>().load(widget.name),
                      child: Text("Réessayer"),
                    ),
                  ],
                ),
              );
            }

            // 3. réussi et affiche le détail d'un personnage
            return SingleChildScrollView();
          },
        ),
      ),
    );
  }
}
