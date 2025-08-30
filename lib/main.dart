import 'package:flutter/material.dart';

import 'src/screens/home_screen.dart';

void main() {
  runApp(const PlantStoreApp());
}

class PlantStoreApp extends StatelessWidget {
  const PlantStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Plant Store',
      theme: ThemeData(
        primarySwatch: Colors.green,
       // fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
