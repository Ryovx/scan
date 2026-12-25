package com.ryovx.scan.api

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.os.Bundle
import android.os.IBinder

class ScanClient(private val context: Context) {
    private var service: IScanService? = null
    private var bound = false

    private val connection = object : ServiceConnection {
        override fun onServiceConnected(name: ComponentName?, binder: IBinder?) {
            service = IScanService.Stub.asInterface(binder)
            listener?.onConnected(apiVersion())
        }

        override fun onServiceDisconnected(name: ComponentName?) {
            service = null
            bound = false
            listener?.onDisconnected()
        }
    }

    var listener: Listener? = null

    interface Listener {
        fun onConnected(apiVersion: Int)
        fun onDisconnected()
        fun onUnavailable(reason: String)
    }

    fun connect(): Boolean {
        if (bound) return true
        val intent = Intent(ACTION).setPackage(PACKAGE)
        bound = context.bindService(intent, connection, Context.BIND_AUTO_CREATE)
        if (!bound) listener?.onUnavailable("Ryovx Scan is not installed, or does not offer the service")
        return bound
    }

    fun disconnect() {
        if (!bound) return
        context.unbindService(connection)
        bound = false
        service = null
    }

    fun apiVersion(): Int = service?.apiVersion() ?: 0

    fun decodeImage(bytes: ByteArray): List<ScanResult> = try {
        service?.decodeImage(bytes) ?: unavailable()
    } catch (error: Exception) {
        listOf(ScanResult.failure(ScanResult.BAD_REQUEST, error.message ?: "the service refused the call"))
    }

    fun generate(request: Bundle): ScanResult = try {
        service?.generate(request) ?: unavailable().first()
    } catch (error: Exception) {
        ScanResult.failure(ScanResult.BAD_REQUEST, error.message ?: "the service refused the call")
    }

    fun scan(options: Bundle = Bundle()): ScanResult = try {
        service?.scan(options) ?: unavailable().first()
    } catch (error: Exception) {
        ScanResult.failure(ScanResult.BAD_REQUEST, error.message ?: "the service refused the call")
    }

    fun cancel(requestId: String) {
        try {
            service?.cancel(requestId)
        } catch (_: Exception) {
        }
    }

    private fun unavailable(): List<ScanResult> =
        listOf(ScanResult.failure(ScanResult.BAD_REQUEST, "the service is not bound; call connect() first"))

    companion object {
        const val PACKAGE = "com.ryovx.scan"
        const val ACTION = "com.ryovx.scan.api.IScanService"
        const val PERMISSION = "com.ryovx.scan.permission.API"
    }
}
