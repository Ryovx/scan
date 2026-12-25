package com.ryovx.scan.api

import org.junit.Assert.assertEquals
import org.junit.Test

class ScanGateTest {
    @Test
    fun `a granted camera opens the scanner`() {
        assertEquals(ScanResult.OK, ScanGate.check(true, true, false, false))
    }

    @Test
    fun `a denied camera is named, not thrown`() {
        assertEquals(ScanResult.PERMISSION_DENIED, ScanGate.check(false, true, false, false))
    }

    @Test
    fun `a device without a camera says so`() {
        assertEquals(ScanResult.NO_CAMERA, ScanGate.check(true, false, false, false))
    }

    @Test
    fun `a second caller is told the scanner is busy`() {
        assertEquals(ScanResult.BUSY, ScanGate.check(true, true, true, false))
    }

    @Test
    fun `a cancelled scan is told it was cancelled`() {
        assertEquals(ScanResult.CANCELLED, ScanGate.check(true, true, false, true))
    }

    @Test
    fun `every status keeps its published code`() {
        assertEquals(0, ScanResult.OK)
        assertEquals(1, ScanResult.NOT_RECOGNISED)
        assertEquals(2, ScanResult.PERMISSION_DENIED)
        assertEquals(3, ScanResult.NO_CAMERA)
        assertEquals(4, ScanResult.CANCELLED)
        assertEquals(5, ScanResult.BUSY)
        assertEquals(6, ScanResult.BAD_REQUEST)
        assertEquals(7, ScanResult.TIMEOUT)
    }
}
