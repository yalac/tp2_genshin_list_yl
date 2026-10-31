import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tp2_genshin_list_yl/locator.dart';
import 'package:tp2_genshin_list_yl/pages/home_pages.dart';
import 'package:tp2_genshin_list_yl/providers/character_provider.dart';

void main() {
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
          create: (_) => CharacterProvider()..load(),
        ),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomePages()),
    );
  }
}
