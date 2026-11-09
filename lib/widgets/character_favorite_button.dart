import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/providers/favorite_provider.dart';

// Bouton favori d'un personnage de la liste (on ne connait que son nom)
class CharacterFavoriteButton extends StatelessWidget {
  const CharacterFavoriteButton({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select<FavoriteProvider, bool>(
      (provider) => provider.isFavoriteName(name),
    );
    final isPending = context.select<FavoriteProvider, bool>(
      (provider) => provider.isPending(name),
    );

    // Pendant le chargement du détail
    if (isPending) {
      return const SizedBox(
        width: 48,
        height: 48,
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: Colors.white,
      ),
      onPressed: () async {
        final provider = context.read<FavoriteProvider>();
        final messenger = ScaffoldMessenger.of(context);

        final success = await provider.toggleByName(name);

        messenger.showSnackBar(
          SnackBar(
            content: Text(
              !success
                  ? "Impossible d'ajouter $name. Vérifiez votre connexion."
                  : isFavorite
                  ? "$name retiré des favoris"
                  : "$name ajouté aux favoris",
            ),
            action: success
                ? SnackBarAction(
                    label: "Annuler",
                    onPressed: () => provider.toggleByName(name),
                  )
                : null,
          ),
        );
      },
    );
  }
}
