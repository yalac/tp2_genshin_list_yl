import 'package:flutter/material.dart';
import 'package:tp2_genshin_list_yl/pages/home_pages.dart';

void main() {
  runApp(GenshinListApp());
}

class GenshinListApp extends StatelessWidget {
  const GenshinListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePages());
  }
}
