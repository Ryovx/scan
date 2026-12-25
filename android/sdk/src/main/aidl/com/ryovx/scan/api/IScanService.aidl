package com.ryovx.scan.api;

import android.os.Bundle;
import com.ryovx.scan.api.ScanResult;

interface IScanService {
    int apiVersion();
    List<ScanResult> decodeImage(in byte[] data);
    ScanResult generate(in Bundle request);
    ScanResult scan(in Bundle options);
    void cancel(in String requestId);
}
