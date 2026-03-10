import 'package:car_show_3d/car_3d_model_controller.dart';
import 'package:car_show_3d/car_flutter_scene.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Car Show 3D")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Car3dModelController(),
                    ),
                  );
                },
                child: Text("Car 3d Model Controller Show"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CarFlutterScene()),
                  );
                },
                child: Text("Car Flutter Science Show"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
