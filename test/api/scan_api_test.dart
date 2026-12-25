import 'dart:typed_data';

import 'dart:ui' show Color;

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:ryovx_scan/api/api_result.dart';
import 'package:ryovx_scan/api/code_writer.dart';
import 'package:ryovx_scan/api/scan_api.dart';
import 'package:ryovx_scan/features/generate/generate_type.dart';
import 'package:ryovx_scan/features/generate/qr/qr_style.dart';

void main() {
  group('the contract other apps rely on', () {
    test('the api version is fixed at 1', () {
      expect(ScanApi.version, 1);
    });

    test('every status has its own stable code', () {
      expect(ApiStatus.values.map((status) => status.code).toSet().length, ApiStatus.values.length);
      expect(ApiStatus.permissionDenied.code, 2);
      expect(ApiStatus.noCamera.code, 3);
      expect(ApiStatus.cancelled.code, 4);
      expect(ApiStatus.busy.code, 5);
      for (final status in ApiStatus.values) {
        expect(ApiStatus.fromCode(status.code), status);
      }
      expect(ApiStatus.fromCode(99), ApiStatus.badRequest);
    });
  });

  group('generating a code', () {
    test('a QR code comes back as a PNG', () {
      final result = ScanApi.generate(content: 'https://ryovx.cc.cd');
      expect(result.status, ApiStatus.ok);
      expect(result.png, isNotNull);
      expect(result.format, 'png');
      final decoded = img.decodePng(result.png!);
      expect(decoded, isNotNull);
    });

    test('the QR code it draws can be read back', () {
      final png = ScanApi.generate(content: 'https://ryovx.cc.cd/scan?id=42').png!;
      final read = ScanApi.decodeImage(png);
      expect(read, hasLength(1));
      expect(read.first.text, 'https://ryovx.cc.cd/scan?id=42');
      expect(read.first.format, 'qrCode');
    });

    test('a styled QR code can still be read back', () {
      final png = ScanApi.generate(
        content: 'WIFI:S:Ryovx;T:WPA;P:cairo2026!;;',
        style: const QrStyle(foreground: Color(0xFF087A80), shape: QrShape.dots),
      ).png!;
      final read = ScanApi.decodeImage(png);
      expect(read.first.text, 'WIFI:S:Ryovx;T:WPA;P:cairo2026!;;');
    });

    test('a barcode comes back and reads back', () {
      final png = ScanApi.generate(content: 'RYOVX-2026', type: 'code128').png!;
      final read = ScanApi.decodeImage(png);
      expect(read.first.text, 'RYOVX-2026');
      expect(read.first.format, 'code128');
    });

    test('empty content and an unknown type are refused, not guessed', () {
      expect(ScanApi.generate(content: '   ').status, ApiStatus.badRequest);
      expect(ScanApi.generate(content: 'x', type: 'qrcode').status, ApiStatus.badRequest);
      expect(ScanApi.generate(content: 'x', type: 'ean13').status, ApiStatus.badRequest);
    });

    test('every offered symbology writes an image', () {
      for (final type in GenerateType.symbologies) {
        final result = ScanApi.generate(content: type.sample, type: type.name);
        expect(result.status, ApiStatus.ok, reason: type.name);
      }
    });
  });

  group('reading an image', () {
    test('empty bytes are a bad request', () {
      expect(ScanApi.decodeImage(Uint8List(0)).single.status, ApiStatus.badRequest);
    });

    test('bytes that are not an image are a bad request', () {
      expect(ScanApi.decodeImage(Uint8List.fromList([1, 2, 3, 4])).single.status, ApiStatus.badRequest);
    });

    test('a blank image is not recognised, not an error', () {
      final blank = img.Image(width: 400, height: 400);
      img.fill(blank, color: img.ColorRgb8(255, 255, 255));
      expect(ScanApi.decodeImage(img.encodePng(blank)).single.status, ApiStatus.notRecognised);
    });

    test('an inverted code is still read', () {
      final png = ScanApi.generate(content: 'https://ryovx.cc.cd/inverted').png!;
      final image = img.decodePng(png)!;
      final inverted = img.Image(width: image.width, height: image.height);
      for (var y = 0; y < image.height; y++) {
        for (var x = 0; x < image.width; x++) {
          final pixel = image.getPixel(x, y);
          inverted.setPixelRgba(x, y, 255 - pixel.r, 255 - pixel.g, 255 - pixel.b, 255);
        }
      }
      final read = ScanApi.decodeImage(img.encodePng(inverted));
      expect(read.first.text, 'https://ryovx.cc.cd/inverted');
    });

    test('two codes in one image come back as two results', () {
      final left = img.decodePng(ScanApi.generate(content: 'https://ryovx.cc.cd/one').png!)!;
      final right = img.decodePng(ScanApi.generate(content: 'https://ryovx.cc.cd/two').png!)!;
      final sheet = img.Image(width: left.width + right.width + 80, height: left.height + 80);
      img.fill(sheet, color: img.ColorRgb8(255, 255, 255));
      img.compositeImage(sheet, left, dstX: 40, dstY: 40);
      img.compositeImage(sheet, right, dstX: 40 + left.width + 40, dstY: 40);
      final read = ScanApi.decodeImage(img.encodePng(sheet));
      expect(read.map((result) => result.text).toSet(), {'https://ryovx.cc.cd/one', 'https://ryovx.cc.cd/two'});
    });
  });
}
