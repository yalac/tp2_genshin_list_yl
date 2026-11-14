import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tp2_genshin_list_yl/models/favorite.dart';

class GenshinImpactDatabase {
  Database? _database;

  // Ouvre la base de données, ou la crée si elle n'existe pas encore
  Future<Database> get database async {
    _database ??= await _open();
    return _database!;
  }

  // Ouvre la base de données
  Future<Database> _open() async {
    final dbFolder = await getDatabasesPath();
    final path = join(dbFolder, 'genshin_favorites.db');
    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  // Crée la table lors de la première ouverture de la base
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        element_text TEXT,
        weapon_text TEXT,
        rarity INTEGER,
        region TEXT,
        affiliation TEXT,
        description TEXT,
        birthday TEXT,
        gender TEXT,
        fandom_url TEXT,
        image_url TEXT,
        personal_note TEXT,
        date_added TEXT NOT NULL
      )
      ''');
  }

  // Ajoute un favori dans la base de données
  Future<void> insert(Favorite favorite) async {
    final db = await database;
    await db.insert('favorites', favorite.toMap());
  }

  // Récupère tous les favoris, du plus récent au plus ancien
  Future<List<Favorite>> getAll() async {
    final db = await database;
    final rows = await db.query('favorites', orderBy: 'date_added DESC');
    return rows.map((row) => Favorite.fromMap(row)).toList();
  }

  // Vérifie si un favori existe déjà grâce à son id
  Future<bool> exists(int id) async {
    final db = await database;
    final rows = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  // Mise à jour de la note d'un favori
  Future<void> updateNote(int id, String? note) async {
    final db = await database;
    await db.update(
      'favorites',
      {'personal_note': note},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Supprime un favori de la base de données grâce à son id
  Future<void> delete(int id) async {
    final db = await database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
