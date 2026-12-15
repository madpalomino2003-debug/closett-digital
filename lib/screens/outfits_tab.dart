import 'package:flutter/material.dart';

import '../components/garment_photo.dart';
import '../services/app_store.dart';

class OutfitsTab extends StatelessWidget {
  const OutfitsTab({super.key});
  @override
  Widget build(BuildContext context) => appStore.outfits.isEmpty
      ? const Center(child: Padding(padding: EdgeInsets.all(32), child: Text('Aún no tienes outfits.\nToca "Nuevo outfit" para combinar tus prendas.', textAlign: TextAlign.center)))
      : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 90), children: [
          for (final o in appStore.outfits)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(o.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                    IconButton(tooltip: 'Eliminar', icon: const Icon(Icons.delete_outline), onPressed: () => appStore.deleteOutfit(o.id!)),
                  ]),
                  SizedBox(
                    height: 110,
                    child: ListView(scrollDirection: Axis.horizontal, children: [
                      for (final g in appStore.garments.where((g) => o.itemIds.contains(g.id)))
                        Padding(padding: const EdgeInsets.only(right: 8), child: ClipRRect(borderRadius: BorderRadius.circular(12), child: SizedBox(width: 90, child: garmentPhoto(g.photo)))),
                    ]),
                  ),
                ]),
              ),
            ),
        ]);
}
