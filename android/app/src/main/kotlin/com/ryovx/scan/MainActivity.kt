package com.ryovx.scan

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import com.ryovx.scan.api.ApiBridge
import com.ryovx.scan.api.ScanApiService
import com.ryovx.scan.api.ScanRelay
import com.ryovx.scan.api.ScanResult
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File


class MainActivity : FlutterActivity() {
    private var pendingPick: MethodChannel.Result? = null
    private var external: MethodChannel? = null
    private var api: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result -> handle(call, result) }
        external = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, EXTERNAL_CHANNEL)
            .also { channel -> channel.setMethodCallHandler { call, result -> handleExternal(call, result) } }
        api = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ApiBridge.CHANNEL)
        deliver(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        deliver(intent)
    }

    private fun deliver(intent: Intent?) {
        when (intent?.action) {
            ScanApiService.ACTION_SCAN -> external?.invokeMethod(
                "scan",
                mapOf(
                    "requestId" to intent.getStringExtra(ScanApiService.EXTRA_REQUEST_ID),
                    "prompt" to intent.getStringExtra(ScanApiService.EXTRA_PROMPT),
                ),
                null,
            )

            ScanApiService.ACTION_ENCODE -> encode(
                intent.getStringExtra(ScanApiService.EXTRA_CONTENT).orEmpty(),
                intent.getStringExtra(ScanApiService.EXTRA_TYPE) ?: "qr",
            )
        }
    }

    private fun handleExternal(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "complete") {
            result.notImplemented()
            return
        }
        val arguments = call.arguments as? Map<*, *>
        val requestId = arguments?.get("requestId") as? String
        val cancelled = arguments?.get("cancelled") as? Boolean ?: false
        if (cancelled) {
            ScanRelay.complete(ScanResult.failure(ScanResult.CANCELLED, "the user closed the scanner", requestId))
        } else {
            ScanRelay.complete(
                ScanResult(
                    ScanResult.OK,
                    arguments?.get("text") as? String,
                    arguments?.get("format") as? String,
                    null,
                    null,
                    requestId,
                ),
            )
        }
        result.success(null)
        finish()
    }

    private fun encode(content: String, type: String) {
        api?.invokeMethod(
            "generate",
            mapOf("content" to content, "type" to type),
            object : MethodChannel.Result {
                override fun success(result: Any?) {
                    val map = result as? Map<*, *>
                    val png = map?.get("png") as? ByteArray
                    val status = map?.get("status") as? Int ?: ScanResult.BAD_REQUEST
                    if (png == null || status != ScanResult.OK) {
                        setResult(Activity.RESULT_CANCELED)
                    } else {
                        setResult(
                            Activity.RESULT_OK,
                            Intent().putExtra(ScanApiService.EXTRA_RESULT_PNG, png)
                                .putExtra(ScanApiService.EXTRA_RESULT_FORMAT, map["format"] as? String ?: "png"),
                        )
                    }
                    finish()
                }

                override fun error(code: String, message: String?, details: Any?) {
                    setResult(Activity.RESULT_CANCELED)
                    finish()
                }

                override fun notImplemented() {
                    setResult(Activity.RESULT_CANCELED)
                    finish()
                }
            },
        )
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
        const val EXTERNAL_CHANNEL = "com.ryovx.scan/external"
        const val PICK_IMAGE_REQUEST = 4711
    }
}
