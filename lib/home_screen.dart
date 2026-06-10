import 'package:flutter/material.dart';

import 'unity_embed_screen.dart';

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
              // TextButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => Car3dObjViewScreen(),
              //       ),
              //     );
              //   },
              //   child: Text("Car 3d Obj View Show"),
              // ),
              // TextButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(builder: (context) => CarFlutterScene()),
              //     );
              //   },
              //   child: Text("Car Flutter Science Show"),
              // ),
              // TextButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => SportCar3dModelControllerScreen(),
              //       ),
              //     );
              //   },
              //   child: Text("Sport Car 3d Model Controller Show"),
              // ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => UnityScreen()),
                  );
                },
                child: Text("Unity Embed Screen"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
