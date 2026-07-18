//Anthony Urbaez - 2023-1394

import 'package:flutter/material.dart';
import 'package:mis_plantas_app/views/planta_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Especies de Plantas",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),

      home: const PlantaPage(),
    );
  }
}