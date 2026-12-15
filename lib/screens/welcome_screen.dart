import 'package:flutter/material.dart';

import '../main.dart';
import 'home_screen.dart';

const ownerName = 'Nadia';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(color: sand, shape: BoxShape.circle),
                  child: const Icon(Icons.checkroom, size: 64, color: ink),
                ),
                const SizedBox(height: 28),
                const Text('Bienvenida a tu closet,', textAlign: TextAlign.center, style: TextStyle(fontSize: 24)),
                const Text(ownerName, textAlign: TextAlign.center, style: TextStyle(fontSize: 40, fontWeight: FontWeight.w600, color: ink)),
                const SizedBox(height: 12),
                const Text('Guarda tus prendas y arma tus outfits.', textAlign: TextAlign.center),
                const SizedBox(height: 36),
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size(200, 50)),
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen())),
                  child: const Text('Entrar'),
                ),
              ]),
            ),
          ),
        ),
      );
}
