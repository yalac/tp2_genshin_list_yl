import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Listes Personnages Genshin Impact'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        color: Colors.deepPurple,
        child: Consumer<CharacterProvider>(
          builder: (context, characterProvider, child) {
            // 1. Chargement de page
            if (characterProvider.state == ListState.loading) {
              return Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            // 2. Erreur avec bouton pour réessayer
            if (characterProvider.state == ListState.error) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      characterProvider.errorMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () => context.read<CharacterProvider>().load(),
                      child: Text("Réessayer"),
                    ),
                  ],
                ),
              );
            }

            // 3. Cas de liste vide
            if (characterProvider.character.isEmpty) {
              return Center(
                child: Text(
                  "Aucun personnage trouvé",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            // 4. Réussi et donc affichage de la liste
            return RefreshIndicator(
              onRefresh: characterProvider.load,
              child: ListView.builder(
                itemCount: characterProvider.character.length,
                itemBuilder: (context, index) {
                  final character = characterProvider.character[index];
                  return ListTile(
                    title: Text(
                      character.name ?? "Nom pas enregistré",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
