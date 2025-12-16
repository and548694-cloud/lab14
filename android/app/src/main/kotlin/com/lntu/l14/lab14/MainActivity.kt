package com.lntu.l14.lab14

import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.lab/native_variant1"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call, result ->
            if (call.method == "getStaticString") {
                // ВАРІАНТ 1: Повертаємо довільну статичну стрічку
                val response = "Hi.Mom!"
                result.success(response)
            } else {
                result.notImplemented()
            }
        }
    }
}