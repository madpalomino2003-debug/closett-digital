import 'package:flutter/material.dart';

import '../components/garment_photo.dart';
import '../models/garment.dart';
import '../services/app_store.dart';
import 'garment_form_screen.dart';

class ClosetTab extends StatefulWidget {
  const ClosetTab({super.key});
  @override
  State<ClosetTab> createState() => _ClosetTabState();
}

class _ClosetTabState extends State<ClosetTab> {
  String filter = 'Todas', query = '';

  @override
  Widget build(BuildContext context) {
    final list = appStore.garments.where((g) =>
        (filter == 'Todas' || (filter == 'Favoritas' ? g.favorite : g.category == filter)) &&
        '${g.name} ${g.color}'.toLowerCase().contains(query.toLowerCase())).toList();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: TextField(onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(hintText: 'Buscar por nombre o color', prefixIcon: Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))))),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [for (final c in ['Todas', 'Favoritas', ...categories]) Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: c == filter, onSelected: (_) => setState(() => filter = c)))]),
      ),
      Expanded(
        child: list.isEmpty
            ? Center(child: Padding(padding: const EdgeInsets.all(32), child: Text(appStore.garments.isEmpty ? 'Tu closet está vacío.\nToca "Agregar prenda" y sube la foto de tu primera prenda.' : 'No hay prendas con ese filtro.', textAlign: TextAlign.center)))
            : GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 220, mainAxisExtent: 270, crossAxisSpacing: 12, mainAxisSpacing: 12),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final g = list[i];
                  return InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GarmentFormScreen(garment: g))),
                    child: Card(
                      margin: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Expanded(child: Stack(fit: StackFit.expand, children: [
                          garmentPhoto(g.photo),
                          Positioned(right: 0, top: 0, child: IconButton(tooltip: 'Favorita', icon: Icon(g.favorite ? Icons.favorite : Icons.favorite_border), onPressed: () => appStore.toggleFavorite(g))),
                        ])),
                        Padding(padding: const EdgeInsets.fromLTRB(10, 8, 10, 0), child: Text(g.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
                        Padding(padding: const EdgeInsets.fromLTRB(10, 0, 10, 8), child: Text('${g.category}${g.color.isEmpty ? '' : ' · ${g.color}'}', maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ]),
                    ),
                  );
                },
              ),
      ),
    ]);
  }
}
