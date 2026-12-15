import 'dart:math';

import 'package:flutter/material.dart';

import '../components/garment_photo.dart';
import '../main.dart';
import '../models/garment.dart';
import '../services/app_store.dart';

class OutfitFormScreen extends StatefulWidget {
  const OutfitFormScreen({super.key});
  @override
  State<OutfitFormScreen> createState() => _OutfitFormState();
}

class _OutfitFormState extends State<OutfitFormScreen> {
  String name = '';
  final selected = <int>{};
  String? problem;

  void suggest() {
    final random = Random();
    selected.clear();
    for (final c in ['Camisetas', 'Pantalones', 'Zapatos']) {
      final options = appStore.garments.where((g) => g.category == c).toList();
      if (options.isNotEmpty) selected.add(options[random.nextInt(options.length)].id!);
    }
    setState(() => problem = selected.isEmpty ? 'Agrega camisetas, pantalones o zapatos para recibir sugerencias.' : null);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Nuevo outfit')),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              TextField(onChanged: (v) => name = v, decoration: const InputDecoration(labelText: 'Nombre (ej. Salida con amigas)')),
              TextButton.icon(onPressed: suggest, icon: const Icon(Icons.shuffle), label: const Text('Sugerir al azar')),
              if (problem != null) Text(problem!, style: const TextStyle(color: Colors.red)),
            ]),
          ),
          Expanded(
            child: appStore.garments.isEmpty
                ? const Center(child: Text('Primero agrega prendas a tu closet.'))
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 140, mainAxisExtent: 160, crossAxisSpacing: 8, mainAxisSpacing: 8),
                    itemCount: appStore.garments.length,
                    itemBuilder: (context, i) {
                      final g = appStore.garments[i];
                      final on = selected.contains(g.id);
                      return GestureDetector(
                        onTap: () => setState(() => on ? selected.remove(g.id) : selected.add(g.id!)),
                        child: Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: on ? ink : Colors.transparent, width: 3)),
                          child: ClipRRect(borderRadius: BorderRadius.circular(9), child: Stack(fit: StackFit.expand, children: [garmentPhoto(g.photo), if (on) const Positioned(right: 4, top: 4, child: Icon(Icons.check_circle, color: ink))])),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () async {
                  if (name.trim().isEmpty) return setState(() => problem = 'Escribe un nombre para el outfit.');
                  if (selected.length < 2) return setState(() => problem = 'Elige al menos 2 prendas.');
                  await appStore.saveOutfit(Outfit(name: name.trim(), itemIds: selected.toList()));
                  if (context.mounted) Navigator.pop(context);
                },
                child: const Text('Guardar outfit'),
              ),
            ),
          ),
        ]),
      );
}
