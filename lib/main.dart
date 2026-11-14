import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/pages/navigation_page.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart';
import 'package:tp2_genshin_list_yl/providers/favorite_provider.dart';
import 'package:tp2_genshin_list_yl/providers/settings_provider.dart';
import 'package:tp2_genshin_list_yl/utils/app_themes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Nécessaire uniquement pour les applications de bureau
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }

  setupLocator();
  runApp(GenshinListApp());
}

class GenshinListApp extends StatelessWidget {
  const GenshinListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CharacterProvider>(
          create: (_) => CharacterProvider(),
        ),
        ChangeNotifierProvider<FavoriteProvider>(
          create: (_) => FavoriteProvider(),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider(),
        ),
      ],
      // gére les paramètres
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: settings.isLoaded ? NavigationPage() : Scaffold(),
        ),
      ),
    );
  }
}
