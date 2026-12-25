import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/multi.dart';
import 'package:zxing_lib/zxing.dart';

import '../features/generate/generate_type.dart';
import '../features/generate/qr/qr_style.dart';
import 'api_result.dart';
import 'code_writer.dart';

abstract final class ScanApi {
  static const int version = 1;

  static List<ApiResult> decodeImage(Uint8List bytes) {
    if (bytes.isEmpty) return const [ApiResult.failure(ApiStatus.badRequest, 'empty image')];
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return const [ApiResult.failure(ApiStatus.badRequest, 'not an image')];
    final source = _luminance(decoded);
    final hints = DecodeHint(tryHarder: true);

    for (final candidate in [source, InvertedLuminanceSource(source)]) {
      final results = _read(BinaryBitmap(HybridBinarizer(candidate)), hints);
      if (results.isNotEmpty) return results;
    }
    return const [ApiResult.failure(ApiStatus.notRecognised)];
  }

  static ApiResult generate({
    required String content,
    String type = 'qr',
    QrStyle style = const QrStyle(),
  }) {
    if (content.trim().isEmpty) return const ApiResult.failure(ApiStatus.badRequest, 'empty content');
    if (type == 'qr') {
      final png = CodeWriter.qr(content, style: style);
      return png == null ? const ApiResult.failure(ApiStatus.badRequest, 'cannot encode') : ApiResult.image(png: png);
    }
    final match = GenerateType.values.where((value) => value.name.toLowerCase() == type.toLowerCase());
    if (match.isEmpty) return const ApiResult.failure(ApiStatus.badRequest, 'unknown type');
    final png = CodeWriter.barcode(content, match.first);
    return png == null ? const ApiResult.failure(ApiStatus.badRequest, 'cannot encode') : ApiResult.image(png: png);
  }

  static List<String> get formats => const [
        'qrCode',
        'dataMatrix',
        'aztec',
        'pdf417',
        'code128',
        'code39',
        'code93',
        'ean13',
        'ean8',
        'upcA',
        'itf',
      ];

  static List<ApiResult> _read(BinaryBitmap bitmap, DecodeHint hints) {
    final results = <ApiResult>[];
    try {
      for (final result in GenericMultipleBarcodeReader(MultiFormatReader()).decodeMultiple(bitmap, hints)) {
        results.add(ApiResult.ok(text: result.text, format: result.barcodeFormat.name));
      }
    } on Exception {
      results.clear();
    }
    if (results.isNotEmpty) return results;
    try {
      final result = MultiFormatReader().decode(bitmap, hints);
      return [ApiResult.ok(text: result.text, format: result.barcodeFormat.name)];
    } on Exception {
      return const [];
    }
  }

  static RGBLuminanceSource _luminance(img.Image source) {
    final pixels = List<int>.filled(source.width * source.height, 0);
    var index = 0;
    for (var y = 0; y < source.height; y++) {
      for (var x = 0; x < source.width; x++) {
        final pixel = source.getPixel(x, y);
        pixels[index++] = (0xFF << 24) | (pixel.r.toInt() << 16) | (pixel.g.toInt() << 8) | pixel.b.toInt();
      }
    }
    return RGBLuminanceSource(source.width, source.height, pixels);
  }
}
