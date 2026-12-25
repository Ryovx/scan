package com.ryovx.scan

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File


class MainActivity : FlutterActivity() {
    private var pendingPick: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result -> handle(call, result) }
    }

    private fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "openAppSettings" -> openSettings(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", packageName, null)), result)
            "openWifiSettings" -> openSettings(Intent(Settings.ACTION_WIFI_SETTINGS), result)
            "pickImage" -> pickImage(result)
            "setScreenBrightness" -> setScreenBrightness(call, result)
            else -> result.notImplemented()
        }
    }

    private fun setScreenBrightness(call: MethodCall, result: MethodChannel.Result) {
        val value = call.argument<Double>("value") ?: -1.0
        window.attributes = window.attributes.apply { screenBrightness = value.toFloat() }
        result.success(null)
    }

    private fun openSettings(intent: Intent, result: MethodChannel.Result) {
        try {
            startActivity(intent)
            result.success(null)
        } catch (error: ActivityNotFoundException) {
            result.error("unavailable", error.message, null)
        }
    }

    private fun pickImage(result: MethodChannel.Result) {
        if (pendingPick != null) {
            result.error("busy", "A picker is already open.", null)
            return
        }
        pendingPick = result
        val intent = Intent(Intent.ACTION_GET_CONTENT).apply {
            type = "image/*"
            addCategory(Intent.CATEGORY_OPENABLE)
        }
        try {
            startActivityForResult(intent, PICK_IMAGE_REQUEST)
        } catch (error: ActivityNotFoundException) {
            pendingPick = null
            result.error("unavailable", error.message, null)
        }
    }

    @Deprecated("startActivityForResult is the smallest bridge that needs no extra dependency")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode != PICK_IMAGE_REQUEST) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val result = pendingPick
        pendingPick = null
        if (result == null) return

        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return
        }
        try {
            val target = File(cacheDir, "scan-input-${System.currentTimeMillis()}.img")
            contentResolver.openInputStream(uri).use { input ->
                requireNotNull(input) { "The picker returned an unreadable image." }
                target.outputStream().use { output -> input.copyTo(output) }
            }
            result.success(target.absolutePath)
        } catch (error: Exception) {
            result.error("unreadable", error.message, null)
        }
    }

    private companion object {
        const val CHANNEL = "com.ryovx.scan/system"
        const val PICK_IMAGE_REQUEST = 4711
    }
}
