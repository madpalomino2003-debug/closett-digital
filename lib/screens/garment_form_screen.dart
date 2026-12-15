import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../components/garment_photo.dart';
import '../models/garment.dart';
import '../services/app_store.dart';

class GarmentFormScreen extends StatefulWidget {
  final Garment? garment;
  const GarmentFormScreen({super.key, this.garment});
  @override
  State<GarmentFormScreen> createState() => _GarmentFormState();
}

class _GarmentFormState extends State<GarmentFormScreen> {
  late String name = widget.garment?.name ?? '';
  late String color = widget.garment?.color ?? '';
  late String category = widget.garment?.category ?? categories.first;
  late String season = widget.garment?.season ?? seasons.first;
  late String photo = widget.garment?.photo ?? '';
  String? problem;

  Future<void> pick(ImageSource source) async {
    try {
      final x = await ImagePicker().pickImage(source: source, maxWidth: 1200, imageQuality: 85);
      if (x != null) setState(() => photo = x.path);
    } catch (_) {
      setState(() => problem = 'No se pudo abrir la cámara o la galería.');
    }
  }

  Widget chips(List<String> options, String value, ValueChanged<String> set) =>
      Wrap(spacing: 8, children: [for (final o in options) ChoiceChip(label: Text(o), selected: o == value, onSelected: (_) => setState(() => set(o)))]);

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.garment == null ? 'Nueva prenda' : 'Editar prenda'), actions: [
          if (widget.garment != null)
            IconButton(tooltip: 'Eliminar', icon: const Icon(Icons.delete_outline), onPressed: () async {
              final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(title: const Text('¿Eliminar esta prenda?'), actions: [TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')), FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Eliminar'))]));
              if (ok != true) return;
              await appStore.deleteGarment(widget.garment!.id!);
              if (context.mounted) Navigator.pop(context);
            }),
        ]),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          ClipRRect(borderRadius: BorderRadius.circular(16), child: SizedBox(height: 260, child: garmentPhoto(photo))),
          Row(children: [
            Expanded(child: TextButton.icon(onPressed: () => pick(ImageSource.camera), icon: const Icon(Icons.photo_camera_outlined), label: const Text('Cámara'))),
            Expanded(child: TextButton.icon(onPressed: () => pick(ImageSource.gallery), icon: const Icon(Icons.photo_library_outlined), label: const Text('Galería'))),
          ]),
          TextFormField(initialValue: name, onChanged: (v) => name = v, decoration: const InputDecoration(labelText: 'Nombre (ej. Jean azul)')),
          TextFormField(initialValue: color, onChanged: (v) => color = v, decoration: const InputDecoration(labelText: 'Color')),
          const SizedBox(height: 16),
          const Text('Categoría'),
          chips(categories, category, (v) => category = v),
          const SizedBox(height: 16),
          const Text('Temporada'),
          chips(seasons, season, (v) => season = v),
          if (problem != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(problem!, style: const TextStyle(color: Colors.red))),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () async {
              if (name.trim().isEmpty) return setState(() => problem = 'Escribe un nombre para la prenda.');
              await appStore.saveGarment(Garment(id: widget.garment?.id, name: name.trim(), category: category, color: color.trim(), season: season, photo: photo, favorite: widget.garment?.favorite ?? false));
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ]),
      );
}
