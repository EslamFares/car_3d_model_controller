import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UnityScreen extends StatelessWidget {
  static const platform = MethodChannel('com.example.unity/channel');

  const UnityScreen({super.key});

  Future<void> openUnity() async {
    try {
      await platform.invokeMethod('openUnity');
    } on PlatformException catch (e) {
      debugPrint("Failed to open Unity: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unity Integration')),
      body: Center(
        child: ElevatedButton(
          onPressed: openUnity,
          child: const Text('Open Unity View'),
        ),
      ),
    );
  }
}
