import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/models/characters_list.dart';
import 'package:tp2_genshin_list_yl/services/characters_api.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  late Future<List<Character>> charactersFuture;

  @override
  void initState() {
    super.initState();
    // L'appel à l'API est lancé UNE seule fois, à la création de l'écran
    //charactersFuture = getListCharacterFromApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Listes Personnages Genshin Impact'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        color: Colors.deepPurple,
        child: FutureBuilder<List<Character>>(
          future: charactersFuture,
          builder: (context, snapshot) {
            // 1. En attente de la réponse du serveur
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            // 2. Erreur, ou liste vide (getListCharactersFromApi retourne [] en cas d'échec)
            if (snapshot.hasError ||
                !snapshot.hasData ||
                snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  'Impossible de charger les personnages',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            // 3. Succès : on affiche les noms des characters de l'API
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final character = snapshot.data![index];
                return Text(
                  character.name ?? 'Nom inconnu',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
