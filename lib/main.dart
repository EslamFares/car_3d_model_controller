import 'package:flutter/material.dart';

import 'unity_embed_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Show 3D',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.blue)),

      // home: const HomeScreen(),
      // home: const SportCar3dModelControllerScreen(),
      // home: const Car3dObjViewScreen(),
      // home: const CarFlutterScene(),
      home: const UnityScreen(),
    );
  }
}
