import 'package:flutter/material.dart';

import '../services/app_store.dart';
import 'closet_tab.dart';
import 'garment_form_screen.dart';
import 'outfit_form_screen.dart';
import 'outfits_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appStore,
        builder: (context, _) => Scaffold(
          appBar: AppBar(title: Text(_index == 0 ? 'Mi Closet' : 'Mis Outfits')),
          body: appStore.loading
              ? const Center(child: CircularProgressIndicator())
              : appStore.error != null
                  ? Center(child: TextButton(onPressed: appStore.load, child: Text('${appStore.error} Reintentar')))
                  : [const ClosetTab(), const OutfitsTab()][_index],
          floatingActionButton: FloatingActionButton.extended(
            icon: const Icon(Icons.add),
            label: Text(_index == 0 ? 'Agregar prenda' : 'Nuevo outfit'),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _index == 0 ? const GarmentFormScreen() : const OutfitFormScreen())),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.checkroom_outlined), label: 'Closet'),
              NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), label: 'Outfits'),
            ],
          ),
        ),
      );
}
