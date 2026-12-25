package com.ryovx.scan.api

import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicReference

internal object ScanRelay {
    private val pending = AtomicReference<Pending?>(null)

    class Pending(val requestId: String) {
        val latch = CountDownLatch(1)
        val result = AtomicReference<ScanResult?>(null)
        @Volatile
        var cancelled = false
    }

    fun begin(requestId: String): Pending? {
        val entry = Pending(requestId)
        return if (pending.compareAndSet(null, entry)) entry else null
    }

    fun complete(result: ScanResult) {
        val entry = pending.getAndSet(null) ?: return
        entry.result.set(result)
        entry.latch.countDown()
    }

    fun cancel(requestId: String) {
        val entry = pending.get() ?: return
        if (entry.requestId != requestId) return
        entry.cancelled = true
        pending.compareAndSet(entry, null)
        entry.latch.countDown()
    }

    fun await(entry: Pending, timeoutMs: Long): ScanResult {
        val answered = entry.latch.await(timeoutMs, TimeUnit.MILLISECONDS)
        pending.compareAndSet(entry, null)
        if (entry.cancelled) return ScanResult.failure(ScanResult.CANCELLED, "the caller went away", entry.requestId)
        val value = entry.result.get()
        if (!answered || value == null) {
            return ScanResult.failure(ScanResult.TIMEOUT, "the scanner did not answer", entry.requestId)
        }
        return value
    }
}
