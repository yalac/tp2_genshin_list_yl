import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/models/character_detail.dart';
import 'package:tp2_genshin_list_yl/providers/favorite_provider.dart';

// widget pour le boutton des favoris
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.detail});

  final CharacterDetail? detail;

  @override
  Widget build(BuildContext context) {
    final id = detail?.id;

    final isFavorite = context.select<FavoriteProvider, bool>(
      (provider) => id != null && provider.isFavorite(id),
    );

    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: Colors.white,
      ),
      onPressed: detail == null
          ? null
          : () {
              final provider = context.read<FavoriteProvider>();
              final current = detail!;
              provider.toggle(current);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  persist: false,
                  content: Text(
                    isFavorite
                        ? "${current.name} retiré des favoris"
                        : "${current.name} ajouté aux favoris",
                  ),
                  action: SnackBarAction(
                    label: "Annuler",
                    onPressed: () => provider.toggle(current),
                  ),
                ),
              );
            },
    );
  }
}
