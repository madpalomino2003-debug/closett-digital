import 'package:flutter/material.dart';

import 'screens/welcome_screen.dart';
import 'services/app_store.dart';

const ink = Color(0xFFCC6C8C); // rosa
const sand = Color(0xFFFCE8EF); // rosa suave

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  appStore.load();
  runApp(MaterialApp(
    title: 'Mi Closet',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: ink).copyWith(primary: ink, surface: Colors.white),
      scaffoldBackgroundColor: Colors.white,
    ),
    home: const WelcomeScreen(),
  ));
}
