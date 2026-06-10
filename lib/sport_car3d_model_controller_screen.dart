// import 'dart:async';
// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_3d_controller/flutter_3d_controller.dart';
// import 'package:flutter_joystick/flutter_joystick.dart';

// class SportCar3dModelControllerScreen extends StatefulWidget {
//   const SportCar3dModelControllerScreen({super.key});

//   @override
//   State<SportCar3dModelControllerScreen> createState() =>
//       _Car3dModelControllerState();
// }

// class _Car3dModelControllerState
//     extends State<SportCar3dModelControllerScreen> {
//   Flutter3DController controller = Flutter3DController();
//   String? chosenAnimation;
//   String? chosenTexture;

//   /*================== furniture =================*/
//   // ignore: unused_field
//   static const String srcGlbFurnitureRoom = 'assets/furniture/room.glb';
//   static const String srcGlbFurnitureDoor =
//       'assets/furniture/wooden_door_low_poly_animated.glb';
//   /*================== furniture =================*/
//   // ignore: unused_field
//   static const String srcGlbBusinessMain = 'assets/business_man.glb';
//   /*================== Src Model =================*/
//   String srcGlb = srcGlbFurnitureDoor;

//   /*================== Virtual Tour =================*/
//   bool _isTourActive = false;
//   Timer? _tourTimer;

//   // Current orbit state
//   double _orbitTheta = 0; // horizontal angle (azimuth) in degrees
//   double _orbitPhi = 75; // vertical angle (elevation) in degrees
//   final double _orbitRadius = 5; // distance from target

//   // Tour auto-rotation speed (degrees per tick)
//   static const double _tourRotationSpeed = 1.0;
//   static const Duration _tourTickInterval = Duration(milliseconds: 30);

//   // Joystick sensitivity
//   static const double _joystickSensitivity = 1.2;

//   @override
//   void initState() {
//     super.initState();
//     controller.onModelLoaded.addListener(() {
//       log('model is loaded : ${controller.onModelLoaded.value}');
//     });
//   }

//   @override
//   void dispose() {
//     _stopTour();
//     super.dispose();
//   }

//   // ─── Virtual Tour Controls ───────────────────────────────────────────────

//   void _startTour() {
//     setState(() => _isTourActive = true);
//     _tourTimer = Timer.periodic(_tourTickInterval, (_) {
//       _orbitTheta = (_orbitTheta + _tourRotationSpeed) % 360;
//       _applyOrbit();
//     });
//   }

//   void _stopTour() {
//     _tourTimer?.cancel();
//     _tourTimer = null;
//     if (mounted) setState(() => _isTourActive = false);
//   }

//   void _toggleTour() {
//     _isTourActive ? _stopTour() : _startTour();
//   }

//   /// Applies the current _orbitTheta / _orbitPhi / _orbitRadius to the camera.
//   void _applyOrbit() {
//     controller.setCameraOrbit(_orbitTheta, _orbitPhi, _orbitRadius);
//   }

//   /// Called every joystick frame while tour is active (or always in manual).
//   void _onJoystickMove(StickDragDetails details) {
//     // x → rotate horizontally, y → tilt vertically
//     _orbitTheta += details.x * _joystickSensitivity;
//     _orbitPhi = (_orbitPhi - details.y * _joystickSensitivity).clamp(
//       10.0,
//       170.0,
//     );
//     _applyOrbit();
//   }

//   // ─── Helpers ─────────────────────────────────────────────────────────────

//   Future<String?> showPickerDialog(
//     String title,
//     List<String> inputList, [
//     String? chosenItem,
//   ]) async {
//     return await showModalBottomSheet<String>(
//       context: context,
//       builder: (ctx) {
//         return SizedBox(
//           height: 250,
//           child: inputList.isEmpty
//               ? Center(child: Text('$title list is empty'))
//               : ListView.separated(
//                   itemCount: inputList.length,
//                   padding: const EdgeInsets.only(top: 16),
//                   itemBuilder: (ctx, index) {
//                     return InkWell(
//                       onTap: () => Navigator.pop(context, inputList[index]),
//                       child: Container(
//                         height: 50,
//                         padding: const EdgeInsets.all(16),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text('(${index + 1}) '),
//                             Expanded(child: Text(inputList[index])),
//                             Icon(
//                               chosenItem == inputList[index]
//                                   ? Icons.check_box
//                                   : Icons.check_box_outline_blank,
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                   separatorBuilder: (_, _) => const Divider(
//                     color: Colors.grey,
//                     thickness: 0.6,
//                     indent: 10,
//                     endIndent: 10,
//                   ),
//                 ),
//         );
//       },
//     );
//   }

//   // ─── Build ────────────────────────────────────────────────────────────────

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xff0d2039),
//         title: const Text(
//           '3D Room Viewer',
//           style: TextStyle(color: Colors.white),
//         ),
//         actions: [
//           // ── Virtual Tour toggle button in AppBar ──
//           Padding(
//             padding: const EdgeInsets.only(right: 12),
//             child: _VirtualTourButton(
//               isActive: _isTourActive,
//               onTap: _toggleTour,
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: _buildControlPanel(),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: RadialGradient(
//             colors: [Color(0xffffffff), Colors.grey],
//             stops: [0.1, 1.0],
//             radius: 0.7,
//             center: Alignment.center,
//           ),
//         ),
//         width: double.infinity,
//         height: double.infinity,
//         child: Stack(
//           children: [
//             // ── 3D Viewer ──
//             Positioned.fill(
//               child: Flutter3DViewer(
//                 activeGestureInterceptor: true,
//                 progressBarColor: Colors.orange,
//                 enableTouch: true,
//                 onProgress: (v) => log('loading: $v'),
//                 onLoad: (addr) async {
//                   log('model loaded : $addr');
//                   final animations = await controller.getAvailableAnimations();
//                   log('Available animations: $animations');
//                   if (animations.isNotEmpty) {
//                     controller.playAnimation(animationName: animations[0]);
//                   }
//                 },
//                 onError: (e) => log('model error : $e'),
//                 controller: controller,
//                 src: srcGlb,
//               ),
//             ),

//             // ── Tour active banner ──
//             if (_isTourActive)
//               Positioned(
//                 top: 12,
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xff0d2039).withValues(alpha: 0.75),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: const [
//                         Icon(
//                           Icons.videocam,
//                           color: Colors.orangeAccent,
//                           size: 16,
//                         ),
//                         SizedBox(width: 6),
//                         Text(
//                           'Virtual Tour — use joystick to guide',
//                           style: TextStyle(color: Colors.white, fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),

//             // ── Joystick (always visible; pans in tour mode, free-orbit otherwise) ──
//             Positioned(
//               left: 10,
//               bottom: 10,
//               child: Joystick(
//                 base: JoystickBase(
//                   decoration: JoystickBaseDecoration(
//                     color: _isTourActive
//                         ? Colors.orangeAccent.withValues(alpha: 0.55)
//                         : Colors.white70,
//                     drawOuterCircle: false,
//                   ),
//                   arrowsDecoration: JoystickArrowsDecoration(
//                     color: _isTourActive ? Colors.orange : Colors.blue,
//                   ),
//                 ),
//                 listener: _onJoystickMove,
//               ),
//             ),

//             // ── Joystick label ──
//             Positioned(
//               left: 10,
//               bottom: 220,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.black38,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text(
//                   _isTourActive ? '🕹 Guide tour' : '🕹 Pan camera',
//                   style: const TextStyle(color: Colors.white, fontSize: 11),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildControlPanel() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         color: Colors.white70,
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _fab(Icons.play_arrow, () => controller.playAnimation()),
//           _fab(Icons.pause, () {
//             controller.pauseAnimation();
//             controller.pauseRotation();
//           }),
//           _fab(Icons.replay, () {
//             controller.resetAnimation();
//             controller.stopRotation();
//           }),
//           _fab(Icons.format_list_bulleted_outlined, () async {
//             final list = await controller.getAvailableAnimations();
//             chosenAnimation = await showPickerDialog(
//               'Animations',
//               list,
//               chosenAnimation,
//             );
//             controller.playAnimation(
//               animationName: chosenAnimation,
//               loopCount: 2,
//             );
//           }),
//           _fab(Icons.list_alt_rounded, () async {
//             final list = await controller.getAvailableTextures();
//             chosenTexture = await showPickerDialog(
//               'Textures',
//               list,
//               chosenTexture,
//             );
//             controller.setTexture(textureName: chosenTexture ?? '');
//           }),
//           _fab(
//             Icons.threed_rotation,
//             () => controller.startRotation(rotationSpeed: 30),
//           ),
//           _fab(
//             Icons.camera_alt_outlined,
//             () => controller.setCameraTarget(0.3, 0.2, 0.4),
//           ),
//           _fab(
//             Icons.cameraswitch_outlined,
//             () => controller.resetCameraTarget(),
//           ),
//           const SizedBox(height: 4),
//         ],
//       ),
//     );
//   }

//   Widget _fab(IconData icon, VoidCallback onPressed) {
//     return Column(
//       children: [
//         IconButton(onPressed: onPressed, icon: Icon(icon)),
//         const SizedBox(height: 4),
//       ],
//     );
//   }
// }

// // ─── Virtual Tour Toggle Button ───────────────────────────────────────────────

// class _VirtualTourButton extends StatelessWidget {
//   final bool isActive;
//   final VoidCallback onTap;

//   const _VirtualTourButton({required this.isActive, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//           color: isActive ? Colors.orangeAccent : Colors.white24,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isActive ? Colors.orange : Colors.white54,
//             width: 1.5,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               isActive ? Icons.stop_circle_outlined : Icons.videocam_outlined,
//               color: isActive ? Colors.white : Colors.white70,
//               size: 16,
//             ),
//             const SizedBox(width: 6),
//             Text(
//               isActive ? 'Stop Tour' : 'Virtual Tour',
//               style: TextStyle(
//                 color: isActive ? Colors.white : Colors.white70,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
