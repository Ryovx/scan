package com.ryovx.scan.api

import android.Manifest
import android.app.Service
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Bundle
import android.os.IBinder
import androidx.core.content.ContextCompat
import com.ryovx.scan.MainActivity
import java.util.UUID
import java.util.concurrent.atomic.AtomicBoolean

class ScanApiService : Service() {
    private var bridge: ApiBridge? = null
    private val scanning = AtomicBoolean(false)

    private val binder = object : IScanService.Stub() {
        override fun apiVersion(): Int = API_VERSION

        override fun decodeImage(data: ByteArray): MutableList<ScanResult> {
            if (data.isEmpty()) {
                return mutableListOf(ScanResult.failure(ScanResult.BAD_REQUEST, "no image bytes"))
            }
            val reply = bridge().call("decodeImage", mapOf("bytes" to data))
                ?: return mutableListOf(ScanResult.failure(ScanResult.TIMEOUT, "no answer from the decoder"))
            return parseList(reply)
        }

        override fun generate(request: Bundle): ScanResult {
            val content = request.getString("content")
            if (content.isNullOrBlank()) return ScanResult.failure(ScanResult.BAD_REQUEST, "no content")
            val reply = bridge().call(
                "generate",
                mapOf(
                    "content" to content,
                    "type" to (request.getString("type") ?: "qr"),
                    "foreground" to request.getInt("foreground", 0xFF000000.toInt()),
                    "background" to request.getInt("background", 0xFFFFFFFF.toInt()),
                    "shape" to (request.getString("shape") ?: "square"),
                    "logo" to request.getByteArray("logo"),
                ),
            ) ?: return ScanResult.failure(ScanResult.TIMEOUT, "no answer from the encoder")
            return parseOne(reply)
        }

        override fun scan(options: Bundle): ScanResult {
            val requestId = UUID.randomUUID().toString()
            val granted = ContextCompat.checkSelfPermission(this@ScanApiService, Manifest.permission.CAMERA) ==
                PackageManager.PERMISSION_GRANTED
            val hasCamera = packageManager.hasSystemFeature(PackageManager.FEATURE_CAMERA_ANY)
            val busy = scanning.get()
            val verdict = ScanGate.check(granted, hasCamera, busy, false)
            if (verdict != ScanResult.OK) {
                return ScanResult.failure(verdict, describe(verdict), requestId)
            }
            if (!scanning.compareAndSet(false, true)) {
                return ScanResult.failure(ScanResult.BUSY, describe(ScanResult.BUSY), requestId)
            }
            val pending = ScanRelay.begin(requestId)
                ?: run {
                    scanning.set(false)
                    return ScanResult.failure(ScanResult.BUSY, "another scan is already open", requestId)
                }
            try {
                val intent = Intent(this@ScanApiService, MainActivity::class.java).apply {
                    action = ACTION_SCAN
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                    putExtra(EXTRA_REQUEST_ID, requestId)
                    putExtra(EXTRA_FORMATS, options.getStringArrayList("formats"))
                    putExtra(EXTRA_PROMPT, options.getString("prompt"))
                }
                startActivity(intent)
                return ScanRelay.await(pending, SCAN_TIMEOUT_MS)
            } finally {
                scanning.set(false)
            }
        }

        override fun cancel(requestId: String) {
            ScanRelay.cancel(requestId)
        }
    }

    override fun onBind(intent: Intent?): IBinder = binder

    override fun onDestroy() {
        bridge?.shutdown()
        bridge = null
        super.onDestroy()
    }

    private fun describe(status: Int): String = when (status) {
        ScanResult.PERMISSION_DENIED -> "the camera permission is not granted"
        ScanResult.NO_CAMERA -> "this device has no camera"
        ScanResult.BUSY -> "another scan is already open"
        ScanResult.CANCELLED -> "the scan was cancelled"
        ScanResult.TIMEOUT -> "the scanner did not answer in time"
        ScanResult.NOT_RECOGNISED -> "no code was found"
        else -> "the request could not be read"
    }

    private fun bridge(): ApiBridge = bridge ?: ApiBridge(this).also { bridge = it }

    private fun parseList(reply: Any?): MutableList<ScanResult> {
        val list = reply as? List<*> ?: return mutableListOf(ScanResult.failure(ScanResult.BAD_REQUEST, "unreadable answer"))
        return list.mapNotNull { parseOne(it) }.toMutableList()
    }

    private fun parseOne(reply: Any?): ScanResult {
        val map = reply as? Map<*, *> ?: return ScanResult.failure(ScanResult.BAD_REQUEST, "unreadable answer")
        return ScanResult(
            map["status"] as? Int ?: ScanResult.BAD_REQUEST,
            map["text"] as? String,
            map["format"] as? String,
            map["png"] as? ByteArray,
            map["message"] as? String,
            map["requestId"] as? String,
        )
    }

    companion object {
        const val API_VERSION = 1
        const val ACTION_SCAN = "com.ryovx.scan.action.SCAN"
        const val ACTION_ENCODE = "com.ryovx.scan.action.ENCODE"
        const val EXTRA_REQUEST_ID = "com.ryovx.scan.extra.REQUEST_ID"
        const val EXTRA_FORMATS = "com.ryovx.scan.extra.FORMATS"
        const val EXTRA_PROMPT = "com.ryovx.scan.extra.PROMPT"
        const val EXTRA_CONTENT = "com.ryovx.scan.extra.ENCODE_CONTENT"
        const val EXTRA_TYPE = "com.ryovx.scan.extra.ENCODE_TYPE"
        const val EXTRA_RESULT_PNG = "com.ryovx.scan.extra.RESULT_PNG"
        const val EXTRA_RESULT_FORMAT = "com.ryovx.scan.extra.RESULT_FORMAT"
        const val ACTION = "com.ryovx.scan.api.IScanService"
        private const val SCAN_TIMEOUT_MS = 180_000L
    }
}
