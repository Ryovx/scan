import 'package:barcode/barcode.dart';

import '../../l10n/app_localizations.dart';

enum GenerateType {
  qr(BarcodeType.QrCode, 'https://ryovx.cc.cd'),
  dataMatrix(BarcodeType.DataMatrix, 'RYOVX-2026'),
  aztec(BarcodeType.Aztec, 'RYOVX-2026'),
  pdf417(BarcodeType.PDF417, 'Ryovx Scan'),
  code128(BarcodeType.Code128, 'RYOVX-2026'),
  code39(BarcodeType.Code39, 'RYOVX 2026'),
  code93(BarcodeType.Code93, 'RYOVX-93'),
  ean13(BarcodeType.CodeEAN13, '629104150021'),
  ean8(BarcodeType.CodeEAN8, '9638507'),
  upcA(BarcodeType.CodeUPCA, '12345678901'),
  itf14(BarcodeType.CodeITF14, '1234567890123'),
  itf(BarcodeType.Itf, '1234567890');

  const GenerateType(this.barcodeType, this.sample);

  static List<GenerateType> get symbologies => values.where((type) => type != GenerateType.qr).toList();

  final BarcodeType barcodeType;
  final String sample;

  bool get isTwoDimensional => switch (this) {
        GenerateType.qr || GenerateType.dataMatrix || GenerateType.aztec || GenerateType.pdf417 => true,
        _ => false,
      };

  bool get carriesUnicode => this == GenerateType.qr;

  bool get isNumeric => switch (this) {
        GenerateType.ean13 ||
        GenerateType.ean8 ||
        GenerateType.upcA ||
        GenerateType.itf14 ||
        GenerateType.itf =>
          true,
        _ => false,
      };

  String label(AppLocalizations l10n) => switch (this) {
        GenerateType.qr => l10n.formatQr,
        GenerateType.dataMatrix => 'Data Matrix',
        GenerateType.aztec => 'Aztec',
        GenerateType.pdf417 => 'PDF417',
        GenerateType.code128 => 'Code 128',
        GenerateType.code39 => 'Code 39',
        GenerateType.code93 => 'Code 93',
        GenerateType.ean13 => 'EAN-13',
        GenerateType.ean8 => 'EAN-8',
        GenerateType.upcA => 'UPC-A',
        GenerateType.itf14 => 'ITF-14',
        GenerateType.itf => 'ITF',
      };
}
