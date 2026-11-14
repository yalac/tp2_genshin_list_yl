import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/models/favorite.dart';
import 'package:tp2_genshin_list_yl/pages/detail_page.dart';
import 'package:tp2_genshin_list_yl/providers/character_detail_provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart'; // -> pour le ListState
import 'package:tp2_genshin_list_yl/providers/favorite_provider.dart';
import 'package:tp2_genshin_list_yl/widgets/character_image.dart';
import 'package:tp2_genshin_list_yl/widgets/error_message.dart';
import 'package:tp2_genshin_list_yl/widgets/loading_widget.dart';
import 'package:tp2_genshin_list_yl/widgets/personal_note.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  // fonction pour modifier les notes
  Future<void> _editNote(Favorite favorite) async {
    final note = await showDialog<String>(
      context: context,
      builder: (_) => PersonalNote(initialNote: favorite.personalNote),
    );
    if (note != null && mounted) {
      context.read<FavoriteProvider>().updateNote(favorite.id, note);
    }
  }

  // fonction pour ouvrir les détails
  void _openDetail(Favorite favorite) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
          create: (_) =>
              CharacterDetailProvider.fromDetail(favorite.toDetail()),
          child: DetailPage(name: favorite.name),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mes favoris")),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        width: double.infinity,
        child: Consumer<FavoriteProvider>(
          builder: (context, favoriteProvider, child) {
            // 1. Chargement
            if (favoriteProvider.state == ListState.loading) {
              return const LoadingWidget();
            }

            // 2. Erreur avec bouton pour réessayer
            if (favoriteProvider.state == ListState.error) {
              return ErrorMessage(
                message: favoriteProvider.errorMessage,
                onRetry: () => context.read<FavoriteProvider>().load(),
              );
            }

            // 3. Aucun favori
            if (favoriteProvider.favorites.isEmpty) {
              return const Center(
                child: Text(
                  "Aucun favori pour l'instant",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            // 4. Liste des favoris
            return ListView.builder(
              itemCount: favoriteProvider.favorites.length,
              itemBuilder: (context, index) {
                final favorite = favoriteProvider.favorites[index];
                final date = DateTime.tryParse(favorite.dateAdded);

                return Dismissible(
                  key: ValueKey(favorite.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    final provider = context.read<FavoriteProvider>();
                    provider.remove(favorite.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        persist: false,
                        content: Text("${favorite.name} retiré des favoris"),
                        action: SnackBarAction(
                          label: "Annuler",
                          onPressed: () => provider.restore(favorite),
                        ),
                      ),
                    );
                  },
                  child: ListTile(
                    leading: SizedBox(
                      width: 50,
                      child: favorite.imageUrl == null
                          ? const Icon(Icons.person, color: Colors.white)
                          : CharacterImage(url: favorite.imageUrl!, height: 50),
                    ),
                    title: Text(
                      favorite.name,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          favorite.personalNote ?? "Aucune note",
                          style: const TextStyle(color: Colors.white70),
                        ),
                        Text(
                          date == null
                              ? favorite.dateAdded
                              : "Ajouté le ${DateFormat("dd/MM/yyyy").format(date)}",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white),
                      onPressed: () => _editNote(favorite),
                    ),
                    onTap: () => _openDetail(favorite),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
