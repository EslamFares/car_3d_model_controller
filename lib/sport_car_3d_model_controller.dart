import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

class SportCar3dModelController extends StatefulWidget {
  const SportCar3dModelController({super.key});

  @override
  State<SportCar3dModelController> createState() =>
      _Car3dModelControllerState();
}

class _Car3dModelControllerState extends State<SportCar3dModelController> {
  Flutter3DController controller = Flutter3DController();
  String? chosenAnimation;
  String? chosenTexture;
  bool changeModel = false;
  /*================== game =================*/
  // String srcGlb = 'assets/game/game.glb';
  String srcGlb =
      "https://raw.githubusercontent.com/tassiogustavo/flutter_3d/main/assets/huggy_wuggy_projectplaytime.glb";
  // "https://drive.google.com/file/d/1xbDM9xUQn5NDvLnkV-_qCrv7DMp03UY9/view?usp=sharing";
  /*================== cars =================*/
  // String srcGlb = 'assets/fcar.glb';

  // String srcGlb = 'assets/cars/car_glb.glb';
  // String srcGlb = "assets/cars/full_car.glb";
  // String srcGlb = 'assets/cars/sport_car.glb';
  // String srcGlb = 'assets/cars/sport_car2.glb';
  // String srcGlb = 'https://modelviewer.dev/shared-assets/models/Astronaut.glb';
  // String srcGlb = 'https://modelviewer.dev/shared-assets/models/Astronaut.glb';
  /*================== cars =================*/

  @override
  void initState() {
    super.initState();
    controller.onModelLoaded.addListener(() {
      debugPrint('model is loaded : ${controller.onModelLoaded.value}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff0d2039),
        title: Text(
          "3d model Controller",
          style: const TextStyle(color: Colors.white),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white70,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                controller.playAnimation();
              },
              icon: const Icon(Icons.play_arrow),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () {
                controller.pauseAnimation();
                //controller.stopAnimation();
                controller.pauseRotation();
              },
              icon: const Icon(Icons.pause),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () {
                controller.resetAnimation();
                controller.stopRotation();
              },
              icon: const Icon(Icons.replay),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () async {
                List<String> availableAnimations = await controller
                    .getAvailableAnimations();
                debugPrint(
                  'Animations : $availableAnimations --- Length : ${availableAnimations.length}',
                );
                chosenAnimation = await showPickerDialog(
                  'Animations',
                  availableAnimations,
                  chosenAnimation,
                );
                //Play animation with loop count
                controller.playAnimation(
                  animationName: chosenAnimation,
                  loopCount: 2,
                );
              },
              icon: const Icon(Icons.format_list_bulleted_outlined),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () async {
                List<String> availableTextures = await controller
                    .getAvailableTextures();
                debugPrint(
                  'Textures : $availableTextures --- Length : ${availableTextures.length}',
                );
                chosenTexture = await showPickerDialog(
                  'Textures',
                  availableTextures,
                  chosenTexture,
                );
                controller.setTexture(textureName: chosenTexture ?? '');
              },
              icon: const Icon(Icons.list_alt_rounded),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () async {
                controller.startRotation(rotationSpeed: 30);
                //controller.pauseRotation();
                //controller.stopRotation();
              },
              icon: const Icon(Icons.threed_rotation),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () {
                controller.setCameraOrbit(20, 20, 5);
                //controller.setCameraTarget(0.3, 0.2, 0.4);
              },
              icon: const Icon(Icons.camera_alt_outlined),
            ),
            const SizedBox(height: 4),
            IconButton(
              onPressed: () {
                controller.resetCameraOrbit();
                //controller.resetCameraTarget();
              },
              icon: const Icon(Icons.cameraswitch_outlined),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.grey,
          gradient: RadialGradient(
            colors: [Color(0xffffffff), Colors.grey],
            stops: [0.1, 1.0],
            radius: 0.7,
            center: Alignment.center,
          ),
        ),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Flexible(
              flex: 1,
              child: Flutter3DViewer(
                //If you pass 'true' the flutter_3d_controller will add gesture interceptor layer
                //to prevent gesture recognizers from malfunctioning on iOS and some Android devices.
                // the default value is true.
                activeGestureInterceptor: true,
                //If you don't pass progressBarColor, the color of defaultLoadingProgressBar will be grey.
                //You can set your custom color or use [Colors.transparent] for hiding loadingProgressBar.
                progressBarColor: Colors.orange,
                //You can disable viewer touch response by setting 'enableTouch' to 'false'
                enableTouch: true,
                //This callBack will return the loading progress value between 0 and 1.0
                onProgress: (double progressValue) {
                  debugPrint('model loading progress : $progressValue');
                },
                //This callBack will call after model loaded successfully and will return model address
                onLoad: (String modelAddress) async {
                  debugPrint('model loaded : $modelAddress');

                  // Get all available animations from the car model
                  // الحصول على جميع الحركات المتاحة في موديل السيارة
                  List<String> animations = await controller
                      .getAvailableAnimations();

                  // Print them to see if "Open Door" actually exists
                  // طباعتها للتأكد إذا كانت حركة "فتح الباب" موجودة فعلاً
                  debugPrint(
                    '❌❌❌Available animations for this car: $animations',
                  );

                  if (animations.isNotEmpty) {
                    // Play the first animation found automatically
                    // تشغيل أول حركة موجودة تلقائياً
                    controller.playAnimation(animationName: animations[0]);
                  } else {
                    debugPrint('This car model has no animations recorded!');
                    // هذا الموديل لا يحتوي على أي حركات مسجلة!
                  }
                  // debugPrint('model loaded : $modelAddress');
                  // controller.playAnimation();
                },
                //this callBack will call when model failed to load and will return failure error
                onError: (String error) {
                  debugPrint('model failed to load : $error');
                },
                //You can have full control of 3d model animations, textures and camera
                controller: controller,
                src: srcGlb,
                //src: 'assets/business_man.glb', //3D model with different animations
                //src: 'assets/sheen_chair.glb', //3D model with different textures
                //src: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb', // 3D model from URL
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> showPickerDialog(
    String title,
    List<String> inputList, [
    String? chosenItem,
  ]) async {
    return await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) {
        return SizedBox(
          height: 250,
          child: inputList.isEmpty
              ? Center(child: Text('$title list is empty'))
              : ListView.separated(
                  itemCount: inputList.length,
                  padding: const EdgeInsets.only(top: 16),
                  itemBuilder: (ctx, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.pop(context, inputList[index]);
                      },
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('(${index + 1}) '),
                            Expanded(child: Text(inputList[index])),
                            Icon(
                              chosenItem == inputList[index]
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (ctx, index) {
                    return const Divider(
                      color: Colors.grey,
                      thickness: 0.6,
                      indent: 10,
                      endIndent: 10,
                    );
                  },
                ),
        );
      },
    );
  }
}
