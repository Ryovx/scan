package com.ryovx.scan.api

internal object ScanGate {
    fun check(permissionGranted: Boolean, hasCamera: Boolean, busy: Boolean, cancelled: Boolean): Int = when {
        !permissionGranted -> ScanResult.PERMISSION_DENIED
        !hasCamera -> ScanResult.NO_CAMERA
        busy -> ScanResult.BUSY
        cancelled -> ScanResult.CANCELLED
        else -> ScanResult.OK
    }
}
