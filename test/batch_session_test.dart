import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:ryovx_scan/features/scan/batch_session.dart';

void main() {
  test('a new code joins the batch', () {
    final session = BatchSession();
    expect(session.add('https://ryovx.cc.cd', BarcodeFormat.qrCode), isTrue);
    expect(session.count, 1);
  });

  test('the same code twice is flagged, not stored twice', () {
    final session = BatchSession();
    session.add('WIFI:S:Ryovx;T:WPA;P:cairo2026!;;', BarcodeFormat.qrCode);
    expect(session.add('WIFI:S:Ryovx;T:WPA;P:cairo2026!;;', BarcodeFormat.qrCode), isFalse);
    expect(session.count, 1);
    expect(session.duplicates, 1);
  });

  test('clearing the batch clears the count too', () {
    final session = BatchSession();
    session.add('one', BarcodeFormat.qrCode);
    session.add('two', BarcodeFormat.qrCode);
    session.clear();
    expect(session.isEmpty, isTrue);
    expect(session.duplicates, 0);
  });
}
