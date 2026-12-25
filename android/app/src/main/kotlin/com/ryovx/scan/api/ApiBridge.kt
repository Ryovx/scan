package com.ryovx.scan.api

import android.content.Context
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

internal class ApiBridge(context: Context) {
    private val ready = CountDownLatch(1)
    private val channel: MethodChannel
    private val engine: FlutterEngine

    init {
        val loader = FlutterInjector.instance().flutterLoader()
        loader.startInitialization(context.applicationContext)
        loader.ensureInitializationComplete(context.applicationContext, null)
        engine = FlutterEngine(context.applicationContext)
        channel = MethodChannel(engine.dartExecutor.binaryMessenger, CHANNEL)
        channel.setMethodCallHandler { call, result ->
            if (call.method == "ready") {
                ready.countDown()
                result.success(true)
            } else {
                result.notImplemented()
            }
        }
        engine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint(loader.findAppBundlePath(), ENTRYPOINT),
        )
    }

    fun call(method: String, arguments: Map<String, Any?>, timeoutMs: Long = TIMEOUT_MS): Any? {
        if (!ready.await(START_MS, TimeUnit.MILLISECONDS)) return null
        val latch = CountDownLatch(1)
        var payload: Any? = null
        var failed = false
        channel.invokeMethod(method, arguments, object : MethodChannel.Result {
            override fun success(result: Any?) {
                payload = result
                latch.countDown()
            }

            override fun error(code: String, message: String?, details: Any?) {
                failed = true
                latch.countDown()
            }

            override fun notImplemented() {
                failed = true
                latch.countDown()
            }
        })
        if (!latch.await(timeoutMs, TimeUnit.MILLISECONDS)) return null
        return if (failed) null else payload
    }

    fun shutdown() {
        engine.destroy()
    }

    companion object {
        const val CHANNEL = "com.ryovx.scan/api"
        const val ENTRYPOINT = "apiEntry"
        private const val START_MS = 8_000L
        private const val TIMEOUT_MS = 20_000L
    }
}
