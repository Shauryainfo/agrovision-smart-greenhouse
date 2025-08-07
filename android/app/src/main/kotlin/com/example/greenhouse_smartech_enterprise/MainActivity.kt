package com.example.greenhouse_smartech_enterprise

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.BinaryMessenger

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger: BinaryMessenger = flutterEngine.dartExecutor.binaryMessenger
        UserApiImpl().let { api ->
            com.example.greenhouse_smartech_enterprise.Pigeon.UserApi.setUp(messenger, api)
        }
    }
}
