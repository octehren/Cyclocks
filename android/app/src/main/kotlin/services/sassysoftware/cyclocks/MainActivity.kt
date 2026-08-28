package services.sassysoftware.cyclocks

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var overlayChannel: MethodChannel? = null
    private var permissionChannel: MethodChannel? = null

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

        permissionChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            ANDROID_PERMISSIONS_CHANNEL,
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "openNotificationPermissionSettings" -> {
                        openNotificationPermissionSettings()
                        result.success(null)
                    }
                    "openOverlayPermissionSettings" -> {
                        CyclockFloatingOverlay.openPermissionSettings(this)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        permissionChannel?.setMethodCallHandler(null)
        permissionChannel = null
        overlayChannel?.setMethodCallHandler(null)
        overlayChannel = null
        CyclockFloatingOverlay.detach()
        super.cleanUpFlutterEngine(flutterEngine)
    }

    private fun openNotificationPermissionSettings() {
        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).apply {
                putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            }
        } else {
            applicationDetailsIntent()
        }
        openSettingsOrApplicationDetails(intent)
    }

    private fun openSettingsOrApplicationDetails(intent: Intent) {
        val resolvedIntent = if (intent.resolveActivity(packageManager) != null) {
            intent
        } else {
            applicationDetailsIntent()
        }
        startActivity(resolvedIntent)
    }

    private fun applicationDetailsIntent(): Intent =
        Intent(
            Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
            Uri.parse("package:$packageName"),
        )

    private companion object {
        const val FLOATING_OVERLAY_CHANNEL =
            "services.sassysoftware.cyclocks/floating_overlay"
        const val ANDROID_PERMISSIONS_CHANNEL =
            "services.sassysoftware.cyclocks/android_permissions"
    }
}
