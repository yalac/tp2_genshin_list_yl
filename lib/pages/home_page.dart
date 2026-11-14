import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/pages/detail_page.dart';
import 'package:tp2_genshin_list_yl/providers/character_detail_provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart';
import 'package:tp2_genshin_list_yl/providers/settings_provider.dart';
import 'package:tp2_genshin_list_yl/utils/character_list_filtres.dart';
import 'package:tp2_genshin_list_yl/widgets/character_favorite_button.dart';
import 'package:tp2_genshin_list_yl/widgets/error_message.dart';
import 'package:tp2_genshin_list_yl/widgets/loading_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _query = "";
  late bool _ascending; // Trie croissant ou décroissant
  Timer? _debounce; // Timer pour attendre l'arrêt d'écriture avant de lancer la recherche

  // Récupère le choix de tri enregistré dans les paramètres
  @override
  void initState() {
    super.initState();
    _ascending = context.read<SettingsProvider>().sortAscending;
  }

  // Annule le timer pour éviter qu'il s'exécute après la fermeture de la page
  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Listes Personnages Genshin Impact')),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Consumer<CharacterProvider>(
          builder: (context, characterProvider, child) {
            // 1. Chargement de page
            if (characterProvider.state == ListState.loading) {
              return LoadingWidget();
            }

            // 2. Erreur avec bouton pour réessayer
            if (characterProvider.state == ListState.error) {
              return ErrorMessage(
                message: characterProvider.errorMessage,
                onRetry: () => context.read<CharacterProvider>().load(),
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
            final charactersSort = sortCharactersByName(
              filterCharactersByName(characterProvider.character, _query),
              ascending: _ascending,
            );

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (value) {
                            _debounce?.cancel();
                            _debounce = Timer(
                              Duration(milliseconds: 500),
                              () => setState(() => _query = value),
                            );
                          },
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Rechercher un personnage",
                            hintStyle: TextStyle(color: Colors.white70),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.white70,
                            ),
                            filled: true,
                            fillColor: Colors.white12,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            setState(() => _ascending = !_ascending),
                        child: Text(
                          _ascending ? "A → Z" : "Z → A",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: charactersSort.isEmpty
                      ? Center(
                          child: Text(
                            "Aucun personnage ne correspond à la recherche",
                            style: TextStyle(color: Colors.white),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: characterProvider.load,
                          child: ListView.builder(
                            itemCount: charactersSort.length,
                            itemBuilder: (context, index) {
                              final character = charactersSort[index];
                              final name = character.name;
                              return ListTile(
                                title: Text(
                                  character.name ?? "Nom pas enregistré",
                                  style: TextStyle(color: Colors.white),
                                ),
                                trailing: name == null
                                    ? null
                                    : CharacterFavoriteButton(name: name),
                                onTap: name == null
                                    ? null
                                    : () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              ChangeNotifierProvider(
                                                create: (_) =>
                                                    CharacterDetailProvider()
                                                      ..load(name),
                                                child: DetailPage(name: name),
                                              ),
                                        ),
                                      ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
