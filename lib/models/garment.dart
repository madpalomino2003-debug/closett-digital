const categories = ['Camisetas', 'Pantalones', 'Vestidos', 'Abrigos', 'Zapatos', 'Accesorios'];
const seasons = ['Todo el año', 'Verano', 'Invierno', 'Otoño/Primavera'];

class Garment {
  final int? id;
  final String name, category, color, season, photo;
  final bool favorite;
  const Garment({this.id, required this.name, required this.category, this.color = '', this.season = 'Todo el año', this.photo = '', this.favorite = false});

  Garment copyWith({String? photo, bool? favorite}) =>
      Garment(id: id, name: name, category: category, color: color, season: season, photo: photo ?? this.photo, favorite: favorite ?? this.favorite);

  Map<String, Object?> toMap() => {'id': id, 'name': name, 'category': category, 'color': color, 'season': season, 'photo': photo, 'favorite': favorite ? 1 : 0};

  factory Garment.fromMap(Map<String, Object?> m) => Garment(
      id: m['id'] as int, name: m['name'] as String, category: m['category'] as String, color: m['color'] as String,
      season: m['season'] as String, photo: m['photo'] as String, favorite: m['favorite'] == 1);
}

class Outfit {
  final int? id;
  final String name;
  final List<int> itemIds;
  const Outfit({this.id, required this.name, required this.itemIds});

  Map<String, Object?> toMap() => {'id': id, 'name': name, 'items': itemIds.join(',')};

  factory Outfit.fromMap(Map<String, Object?> m) => Outfit(
      id: m['id'] as int, name: m['name'] as String,
      itemIds: (m['items'] as String).isEmpty ? [] : (m['items'] as String).split(',').map(int.parse).toList());
}
