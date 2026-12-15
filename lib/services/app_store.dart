import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/garment.dart';
import 'database_service.dart';

class AppStore extends ChangeNotifier {
  List<Garment> garments = [];
  List<Outfit> outfits = [];
  bool loading = true;
  String? error;

  Future<void> load() async {
    try {
      final db = await DatabaseService.instance.db;
      garments = (await db.query('garments', orderBy: 'id DESC')).map(Garment.fromMap).toList();
      outfits = (await db.query('outfits', orderBy: 'id DESC')).map(Outfit.fromMap).toList();
      error = null;
    } catch (_) {
      error = 'No se pudieron cargar los datos.';
    }
    loading = false;
    notifyListeners();
  }

  /// Copia la foto a la carpeta de la app para que no se pierda.
  Future<String> _keepPhoto(String path) async {
    if (kIsWeb || path.isEmpty || path.startsWith('asset:')) return path;
    final dir = (await getApplicationDocumentsDirectory()).path;
    if (path.startsWith(dir)) return path;
    final dest = p.join(dir, '${DateTime.now().millisecondsSinceEpoch}.jpg');
    await File(path).copy(dest);
    return dest;
  }

  Future<void> saveGarment(Garment g) async {
    final db = await DatabaseService.instance.db;
    final saved = g.copyWith(photo: await _keepPhoto(g.photo));
    saved.id == null ? await db.insert('garments', saved.toMap()) : await db.update('garments', saved.toMap(), where: 'id = ?', whereArgs: [saved.id]);
    await load();
  }

  Future<void> toggleFavorite(Garment g) => saveGarment(g.copyWith(favorite: !g.favorite));

  Future<void> deleteGarment(int id) async {
    final db = await DatabaseService.instance.db;
    await db.delete('garments', where: 'id = ?', whereArgs: [id]);
    for (final o in outfits.where((o) => o.itemIds.contains(id))) {
      await db.update('outfits', Outfit(id: o.id, name: o.name, itemIds: o.itemIds.where((i) => i != id).toList()).toMap(), where: 'id = ?', whereArgs: [o.id]);
    }
    await load();
  }

  Future<void> saveOutfit(Outfit o) async {
    final db = await DatabaseService.instance.db;
    await db.insert('outfits', o.toMap());
    await load();
  }

  Future<void> deleteOutfit(int id) async {
    final db = await DatabaseService.instance.db;
    await db.delete('outfits', where: 'id = ?', whereArgs: [id]);
    await load();
  }
}

final appStore = AppStore();
