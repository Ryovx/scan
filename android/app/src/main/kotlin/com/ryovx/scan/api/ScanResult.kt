package com.ryovx.scan.api

import android.os.Parcel
import android.os.Parcelable

class ScanResult(
    @JvmField val status: Int,
    @JvmField val text: String?,
    @JvmField val format: String?,
    @JvmField val png: ByteArray?,
    @JvmField val message: String?,
    @JvmField val requestId: String?,
) : Parcelable {
    override fun writeToParcel(out: Parcel, flags: Int) {
        out.writeInt(status)
        out.writeString(text)
        out.writeString(format)
        out.writeByteArray(png)
        out.writeString(message)
        out.writeString(requestId)
    }

    override fun describeContents(): Int = 0

    companion object {
        const val OK = 0
        const val NOT_RECOGNISED = 1
        const val PERMISSION_DENIED = 2
        const val NO_CAMERA = 3
        const val CANCELLED = 4
        const val BUSY = 5
        const val BAD_REQUEST = 6
        const val TIMEOUT = 7

        @JvmField
        val CREATOR: Parcelable.Creator<ScanResult> = object : Parcelable.Creator<ScanResult> {
            override fun createFromParcel(source: Parcel) = ScanResult(
                source.readInt(),
                source.readString(),
                source.readString(),
                source.createByteArray(),
                source.readString(),
                source.readString(),
            )

            override fun newArray(size: Int) = arrayOfNulls<ScanResult>(size)
        }

        fun failure(status: Int, message: String, requestId: String? = null) =
            ScanResult(status, null, null, null, message, requestId)
    }
}
