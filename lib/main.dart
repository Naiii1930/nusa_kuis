
import 'package:flutter/material.dart';

import 'ui/kategori/kategori_screen.dart';

void main() {
  runApp(const NusaKuisApp());
}

class NusaKuisApp extends StatelessWidget {
  const NusaKuisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NusaKuis',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750E8),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F4FF),
        fontFamily: 'Roboto',
      ),
      home: const KategoriScreen(),
    );
  }
}
