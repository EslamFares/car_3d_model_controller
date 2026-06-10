package com.eslamfares.car_show_3d

import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.MethodChannel
import android.content.Intent

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.unity/channel"
    override fun configureFlutterEngine(flutterEngine: io.flutter.embedding.engine.FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            if (call.method == "openUnity") {
                val intent = Intent(this, com.unity3d.player.UnityPlayerGameActivity::class.java)  // 👈
                startActivity(intent)
                result.success(true)
            } else {
                result.notImplemented()
            }
        }
    }
}