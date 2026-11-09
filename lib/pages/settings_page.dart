import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/providers/settings_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Paramètres")),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return ListView(
            children: [
              // 1. Mode sombre
              SwitchListTile(
                title: const Text(
                  "Mode sombre",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  "Violet foncé au lieu du violet clair",
                  style: TextStyle(color: Colors.white70),
                ),
                value: settings.isDarkMode,
                onChanged: (value) =>
                    context.read<SettingsProvider>().setDarkMode(value),
              ),

              // 2. Tri par défaut
              ListTile(
                title: const Text(
                  "Tri par défaut",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  "Appliqué lors de l'ouverture de l'application",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text("A → Z")),
                    ButtonSegment(value: false, label: Text("Z → A")),
                  ],
                  selected: {settings.sortAscending},
                  onSelectionChanged: (selection) => context
                      .read<SettingsProvider>()
                      .setSortAscending(selection.first),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
