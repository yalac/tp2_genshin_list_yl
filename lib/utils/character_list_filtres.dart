import 'package:tp2_genshin_list_yl/models/characters_list.dart';

// Avoir tous les personnages en minuscule
List<Character> filterCharactersByName(
  List<Character> characters,
  String query,
) {
  final search = query.trim().toLowerCase();

  if (search.isEmpty) {
    return List<Character>.of(characters);
  }

  return characters
      .where((character) => (character.name ?? "").toLowerCase().contains(search))
      .toList();
}

// Trier les personnages
List<Character> sortCharactersByName(
  List<Character> characters, {
  bool ascending = true,
}) {
  final sorted = List<Character>.of(characters);

  sorted.sort((a, b) {
    final result = (a.name ?? "").toLowerCase().compareTo(
      (b.name ?? "").toLowerCase(),
    );
    return ascending ? result : -result;
  });

  return sorted;
}
