import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_detail_provider.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart';
import 'package:tp2_genshin_list_yl/widgets/character_image.dart';
import 'package:tp2_genshin_list_yl/widgets/error_message.dart';
import 'package:tp2_genshin_list_yl/widgets/favorite_button.dart';
import 'package:tp2_genshin_list_yl/widgets/information_line.dart';
import 'package:tp2_genshin_list_yl/widgets/loading_widget.dart'; // -> utilisation du ListState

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
        actions: [
          // Permet au bouton de favori de lire le détail
          Consumer<CharacterDetailProvider>(
            builder: (context, characterDetailProvider, child) =>
                FavoriteButton(detail: characterDetailProvider.detail),
          ),
        ],
      ),
      body: Container(
        color: Colors.deepPurple,
        width: double.infinity,
        child: Consumer<CharacterDetailProvider>(
          builder: (context, characterDetailProvider, child) {
            // 1. Chargement de la page
            if (characterDetailProvider.state == ListState.loading) {
              return LoadingWidget();
            }

            // 2. Erreur avec bouton pour réessayer
            if (characterDetailProvider.state == ListState.error ||
                characterDetailProvider.detail == null) {
              return ErrorMessage(
                message: characterDetailProvider.errorMessage,
                onRetry: () =>
                    context.read<CharacterDetailProvider>().load(widget.name),
              );
            }

            // 3. réussi et affiche le détail d'un personnage
            final detail = characterDetailProvider.detail!;
            return SingleChildScrollView(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (detail.imageUrl != null)
                    Center(child: CharacterImage(url: detail.imageUrl!)),
                  SizedBox(height: 16),
                  Text(
                    detail.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      if (detail.elementText != null)
                        Chip(label: Text(detail.elementText!)),
                      if (detail.weaponText != null)
                        Chip(label: Text(detail.weaponText!)),
                      if (detail.rarity != null)
                        Chip(label: Text("★" * detail.rarity!)),
                    ],
                  ),
                  SizedBox(height: 12),
                  InformationLine(label: "Région", value: detail.region),
                  InformationLine(
                    label: "Affiliation",
                    value: detail.affiliation,
                  ),
                  InformationLine(
                    label: "Anniversaire",
                    value: detail.birthday,
                  ),
                  InformationLine(label: "Genre", value: detail.gender),
                  SizedBox(height: 12),
                  Text(
                    detail.description ?? "Aucune description",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 12),
                  if (detail.fandomUrl != null)
                    SelectableText(
                      detail.fandomUrl!,
                      style: TextStyle(color: Colors.lightBlueAccent),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
