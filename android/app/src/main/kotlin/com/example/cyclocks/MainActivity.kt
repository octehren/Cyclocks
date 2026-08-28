package com.example.cyclocks

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var overlayChannel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        overlayChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            FLOATING_OVERLAY_CHANNEL,
        ).also { channel ->
            CyclockFloatingOverlay.attach(applicationContext) { action ->
                runOnUiThread { channel.invokeMethod(action, null) }
            }
            channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "hasPermission" -> result.success(CyclockFloatingOverlay.hasPermission())
                    "requestPermission" -> {
                        CyclockFloatingOverlay.requestPermission(this)
                        result.success(null)
                    }
                    "show" -> {
                        val isRunning = call.argument<Boolean>("isRunning") ?: false
                        result.success(CyclockFloatingOverlay.show(isRunning))
                    }
                    "update" -> {
                        val isRunning = call.argument<Boolean>("isRunning") ?: false
                        CyclockFloatingOverlay.update(isRunning)
                        result.success(null)
                    }
                    "hide" -> {
                        CyclockFloatingOverlay.hide()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        overlayChannel?.setMethodCallHandler(null)
        overlayChannel = null
        CyclockFloatingOverlay.detach()
        super.cleanUpFlutterEngine(flutterEngine)
    }

    private companion object {
        const val FLOATING_OVERLAY_CHANNEL = "com.example.cyclocks/floating_overlay"
    }
}
