import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  DatabaseService._();
  static final instance = DatabaseService._();
  Database? _db;
  Future<Database> get db async => _db ??= await _open();

  Future<Database> _open() async => openDatabase(
        join(await getDatabasesPath(), 'closet.db'),
        version: 1,
        onCreate: (db, v) async {
          await db.execute('CREATE TABLE garments(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, category TEXT NOT NULL, color TEXT NOT NULL, season TEXT NOT NULL, photo TEXT NOT NULL, favorite INTEGER NOT NULL DEFAULT 0)');
          await db.execute('CREATE TABLE outfits(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, items TEXT NOT NULL)');
          const samples = [
            ('Vestido negro', 'Vestidos', 'Negro', 'Todo el año'),
            ('Top verde off-shoulder', 'Camisetas', 'Verde', 'Todo el año'),
            ('Blusa café con capa', 'Camisetas', 'Café', 'Otoño/Primavera'),
            ('Jean ancho y suéter rayado', 'Pantalones', 'Azul', 'Otoño/Primavera'),
            ('Top de lunares', 'Camisetas', 'Negro', 'Verano'),
            ('Polo azul marino', 'Camisetas', 'Azul marino', 'Todo el año'),
            ('Camiseta California', 'Camisetas', 'Azul marino', 'Verano'),
            ('Top amarillo con estrella', 'Camisetas', 'Amarillo', 'Verano'),
            ('Suéter blanco', 'Camisetas', 'Blanco', 'Invierno'),
            ('Top rosa con lazo', 'Camisetas', 'Rosa', 'Verano'),
            ('Top negro cruzado', 'Camisetas', 'Negro', 'Todo el año'),
          ];
          for (final (i, s) in samples.indexed) {
            await db.insert('garments', {'name': s.$1, 'category': s.$2, 'color': s.$3, 'season': s.$4, 'photo': 'asset:${i + 1}', 'favorite': 0});
          }
        },
      );
}
