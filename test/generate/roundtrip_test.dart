import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:barcode/barcode.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/zxing.dart';

class Sample {
  const Sample(this.name, this.type, this.data, this.format);
  final String name;
  final BarcodeType type;
  final String data;
  final BarcodeFormat format;
}

const samples = <Sample>[
  Sample('QR', BarcodeType.QrCode, 'https://ryovx.cc.cd/scan', BarcodeFormat.qrCode),
  Sample('DataMatrix', BarcodeType.DataMatrix, 'RYOVX-DM-2026', BarcodeFormat.dataMatrix),
  Sample('Aztec', BarcodeType.Aztec, 'RYOVX-AZ-2026', BarcodeFormat.aztec),
  Sample('PDF417', BarcodeType.PDF417, 'RYOVX-SCAN-2026', BarcodeFormat.pdf417),
  Sample('Code128', BarcodeType.Code128, 'RYOVX-2026', BarcodeFormat.code128),
  Sample('Code39', BarcodeType.Code39, 'RYOVX 2026', BarcodeFormat.code39),
  Sample('Code93', BarcodeType.Code93, 'RYOVX-93', BarcodeFormat.code93),
  Sample('EAN13', BarcodeType.CodeEAN13, '629104150021', BarcodeFormat.ean13),
  Sample('EAN8', BarcodeType.CodeEAN8, '9638507', BarcodeFormat.ean8),
  Sample('UPCA', BarcodeType.CodeUPCA, '12345678901', BarcodeFormat.upcA),
  Sample('ITF14', BarcodeType.CodeITF14, '1234567890123', BarcodeFormat.itf),
  Sample('ITF', BarcodeType.Itf, '1234567890', BarcodeFormat.itf),
];

Future<ui.Image> render(Barcode bc, String data, {required bool twoDimensional, int size = 0}) async {
  const quiet = 48;
  final width = size != 0 ? size : (twoDimensional ? 800 : 1200);
  final height = twoDimensional ? width : (width / 3).round();
  final elements = bc.make(data, width: (width - quiet * 2).toDouble(), height: (height - quiet * 2).toDouble(), drawText: false);
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  canvas.drawRect(ui.Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()), ui.Paint()..color = const ui.Color(0xFFFFFFFF));
  canvas.translate(quiet.toDouble(), quiet.toDouble());
  final paint = ui.Paint()..color = const ui.Color(0xFF000000);
  for (final element in elements) {
    if (element is! BarcodeBar || !element.black) continue;
    final left = element.left.floorToDouble();
    final top = element.top.floorToDouble();
    final right = (element.left + element.width).ceilToDouble();
    final bottom = (element.top + element.height).ceilToDouble();
    canvas.drawRect(ui.Rect.fromLTRB(left, top, right, bottom), paint);
  }
  return recorder.endRecording().toImage(width, height);
}

Future<String?> decode(ui.Image image, BarcodeFormat format) async {
  final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
  if (data == null) return null;
  final rgba = data.buffer.asUint8List();
  final argb = List<int>.filled(rgba.length ~/ 4, 0);
  for (var i = 0; i < argb.length; i++) {
    argb[i] = (0xFF << 24) | (rgba[i * 4] << 16) | (rgba[i * 4 + 1] << 8) | rgba[i * 4 + 2];
  }
  final source = RGBLuminanceSource(image.width, image.height, argb);
  final bitmap = BinaryBitmap(HybridBinarizer(source));
  final hints = DecodeHint(possibleFormats: [format], pureBarcode: true, tryHarder: true, returnCodabarStartEnd: true);
  try {
    return MultiFormatReader().decode(bitmap, hints).text;
  } catch (_) {
    return null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final sample in samples) {
    test('${sample.name} round-trips', () async {
      final bc = Barcode.fromType(sample.type);
      const twoDimensional = {BarcodeType.QrCode, BarcodeType.DataMatrix, BarcodeType.Aztec, BarcodeType.PDF417};
      final isTwoDimensional = twoDimensional.contains(sample.type);
      String? decoded;
      for (final size in isTwoDimensional ? const [600, 800, 1000] : const [900, 1200, 1500]) {
        final image = await render(bc, sample.data, twoDimensional: isTwoDimensional, size: size);
        decoded = await decode(image, sample.format);
        if (decoded != null) break;
      }
      // ignore: avoid_print
      print('${sample.name}: ${decoded ?? "FAILED"}');
      expect(decoded, isNotNull);
      final matches = decoded == sample.data || (decoded!.startsWith(sample.data) && decoded.length - sample.data.length <= 1);
      expect(matches, isTrue, reason: '${sample.name} decoded as $decoded');
    });
  }
}
