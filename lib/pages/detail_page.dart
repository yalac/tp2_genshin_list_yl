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
                      onPressed: () => context
                          .read<CharacterDetailProvider>()
                          .load(widget.name),
                      child: Text("Réessayer"),
                    ),
                  ],
                ),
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
                    Center(
                      child: Image.network(
                        detail.imageUrl!,
                        height: 300,
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return SizedBox(
                            height: 300,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                        errorBuilder: ((context, error, stackTrace) => SizedBox(
                          height: 300,
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              color: Colors.white,
                              size: 64,
                            ),
                          ),
                        )),
                      ),
                    ),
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
                  _InfoLine(label: "Région", value: detail.region),
                  _InfoLine(label: "Affiliation", value: detail.affiliation),
                  _InfoLine(label: "Anniversaire", value: detail.birthday),
                  _InfoLine(label: "Genre", value: detail.gender),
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

/// Une ligne « Étiquette : valeur » ; « Non renseigné » si la valeur manque.
class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        "$label : ${value ?? "Non renseigné"}",
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
