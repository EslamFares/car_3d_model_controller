// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_3d_controller/flutter_3d_controller.dart';
// import 'package:flutter_joystick/flutter_joystick.dart';

// class Car3dObjViewScreen extends StatefulWidget {
//   const Car3dObjViewScreen({super.key});

//   @override
//   State<Car3dObjViewScreen> createState() => _Car3dObjViewScreenState();
// }

// class _Car3dObjViewScreenState extends State<Car3dObjViewScreen> {
//   String srcObj = 'assets/flutter_dash.obj';
//   // String srcObj = 'assets/cars/Chevrolet_Camaro_SS_High.obj';

//   double x = 0;
//   double y = 0;
//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xff0d2039),
//         title: Text(
//           "3d obj Controller",
//           style: const TextStyle(color: Colors.white),
//         ),
//       ),

//       body: Container(
//         decoration: const BoxDecoration(
//           color: Colors.grey,
//           gradient: RadialGradient(
//             colors: [Color(0xffffffff), Colors.grey],
//             stops: [0.1, 1.0],
//             radius: 0.7,
//             center: Alignment.center,
//           ),
//         ),
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height,
//         child: Stack(
//           children: [
//             Positioned.fill(
//               child: Flutter3DViewer.obj(
//                 src: srcObj,

//                 //src : 'assets/flutter_dash.obj',
//                 //src: 'https://raw.githubusercontent.com/m-r-davari/content-holder/refs/heads/master/flutter_3d_controller/flutter_dash_model/flutter_dash.obj',
//                 scale: 5,
//                 // Initial scale of obj model
//                 cameraX: 0,
//                 // Initial cameraX position of obj model
//                 cameraY: 0,
//                 //Initial cameraY position of obj model
//                 cameraZ: 50,
//                 //Initial cameraZ position of obj model
//                 //This callBack will return the loading progress value between 0 and 1.0
//                 onProgress: (double progressValue) {
//                   debugPrint('model loading progress : $progressValue');
//                 },
//                 //This callBack will call after model loaded successfully and will return model address
//                 onLoad: (String modelAddress) {
//                   debugPrint('model loaded : $modelAddress');
//                 },
//                 //this callBack will call when model failed to load and will return failure erro
//                 onError: (String error) {
//                   debugPrint('model failed to load : $error');
//                 },
//               ),
//             ),
//             //*================================ Joy stock ==============================*/
//             Positioned(
//               left: 10,
//               bottom: 10,
//               child: Joystick(
//                 base: JoystickBase(
//                   decoration: JoystickBaseDecoration(
//                     color: Colors.black,
//                     drawOuterCircle: false,
//                   ),
//                   arrowsDecoration: JoystickArrowsDecoration(
//                     color: Colors.blue,
//                   ),
//                 ),
//                 listener: (details) {
//                   // log("details: ${details.x}, ${details.y}");

//                   // controller.setCameraTarget(details.x, details.y, 10);
//                   x = details.x;
//                   y = details.y;
//                   setState(() {});
//                   log("x: $x, y: $y");
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
