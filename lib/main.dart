import 'package:car_show_3d/sport_car_3d_model_controller.dart';
import 'package:flutter/material.dart';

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
      home: const SportCar3dModelController(),
      // home: const Car3dModelController(),
      // home: const CarFlutterScene(),
    );
  }
}
