import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:ryovx_scan/core/barcode/model/scan_payload.dart';
import 'package:ryovx_scan/core/barcode/parse/payload_parser.dart';

ScanPayload parse(String value, [BarcodeFormat format = BarcodeFormat.qrCode]) =>
    PayloadParser.parse(value, format);

void main() {
  group('links', () {
    test('keeps the address exactly as the code carried it', () {
      final payload = parse('https://ryovx.cc.cd/scan?id=42') as LinkPayload;
      expect(payload.uri.host, 'ryovx.cc.cd');
      expect(payload.raw, 'https://ryovx.cc.cd/scan?id=42');
      expect(payload.isSecure, isTrue);
    });

    test('flags an unencrypted address', () {
      final payload = parse('http://example.com/a') as LinkPayload;
      expect(payload.isSecure, isFalse);
    });

    test('gives a bare host a secure scheme', () {
      final payload = parse('www.ryovx.cc.cd') as LinkPayload;
      expect(payload.uri.scheme, 'https');
      expect(payload.uri.host, 'www.ryovx.cc.cd');
    });

    test('a sentence with a dot is not a link', () {
      expect(parse('Dr. Smith, gate 4'), isA<TextPayload>());
    });
  });

  group('wi-fi', () {
    test('reads name, type, password and hidden flag', () {
      final payload = parse('WIFI:S:Ryovx Studio;T:WPA;P:cairo 2026;H:true;;') as WifiPayload;
      expect(payload.ssid, 'Ryovx Studio');
      expect(payload.security, 'WPA');
      expect(payload.password, 'cairo 2026');
      expect(payload.hidden, isTrue);
    });

    test('honours escaped separators', () {
      final payload = parse(r'WIFI:S:Cafe\;Bar;T:WEP;P:a\:b\,c;;') as WifiPayload;
      expect(payload.ssid, 'Cafe;Bar');
      expect(payload.password, 'a:b,c');
    });

    test('an open network has no password', () {
      final payload = parse('WIFI:S:Guest;T:nopass;P:;;') as WifiPayload;
      expect(payload.security, isNull);
      expect(payload.isOpen, isTrue);
    });

    test('a code without a name is not a wi-fi payload', () {
      expect(parse('WIFI:T:WPA;P:secret;;'), isA<TextPayload>());
    });
  });

  group('contacts', () {
    const card = 'BEGIN:VCARD\n'
        'VERSION:3.0\n'
        'N:Muhammad;AbdulRahman;;;\n'
        'FN:AbdulRahman Muhammad\n'
        'ORG:Ryovx\n'
        'TITLE:Founder\n'
        'TEL;TYPE=CELL:+201202796489\n'
        'item1.EMAIL;TYPE=WORK:bedob3401@gmail.com\n'
        'URL:https://ryovx.cc.cd\n'
        'NOTE:Line one\\nLine two\n'
        'END:VCARD';

    test('reads the fields a person needs', () {
      final payload = parse(card) as ContactPayload;
      expect(payload.card.displayName, 'AbdulRahman Muhammad');
      expect(payload.card.organization, 'Ryovx');
      expect(payload.card.jobTitle, 'Founder');
      expect(payload.card.phones.single.value, '+201202796489');
      expect(payload.card.phones.single.label, 'Cell');
      expect(payload.card.emails.single.value, 'bedob3401@gmail.com');
      expect(payload.card.websites.single.value, 'https://ryovx.cc.cd');
      expect(payload.card.note, 'Line one\nLine two');
    });

    test('joins a folded line back together', () {
      final payload = parse('BEGIN:VCARD\nVERSION:3.0\nFN:AbdulRahman\n  Muhammad\nEND:VCARD') as ContactPayload;
      expect(payload.card.formattedName, 'AbdulRahman Muhammad');
    });

    test('falls back to the name components', () {
      final payload = parse('BEGIN:VCARD\nN:Rabie;Muhammad\nEND:VCARD') as ContactPayload;
      expect(payload.card.displayName, 'Muhammad Rabie');
    });
  });

  group('messages and calls', () {
    test('mailto keeps subject and body', () {
      final payload = parse('mailto:a@b.co?subject=Hello&body=Two%20lines') as EmailPayload;
      expect(payload.address, 'a@b.co');
      expect(payload.subject, 'Hello');
      expect(payload.body, 'Two lines');
    });

    test('MATMSG is read too', () {
      final payload = parse('MATMSG:TO:a@b.co;SUB:Hi;BODY:There;;') as EmailPayload;
      expect(payload.address, 'a@b.co');
      expect(payload.subject, 'Hi');
    });

    test('tel strips the scheme', () {
      expect((parse('tel:+201202796489') as PhonePayload).number, '+201202796489');
    });

    test('sms keeps the message', () {
      final payload = parse('smsto:+201202796489:On%20my%20way') as SmsPayload;
      expect(payload.number, '+201202796489');
      expect(payload.body, 'On my way');
    });
  });

  group('location', () {
    test('reads coordinates and label', () {
      final payload = parse('geo:30.0444,31.2357?q=Tahrir%20Square') as LocationPayload;
      expect(payload.latitude, closeTo(30.0444, 0.0001));
      expect(payload.longitude, closeTo(31.2357, 0.0001));
      expect(payload.label, 'Tahrir Square');
    });

    test('rejects impossible coordinates', () {
      expect(parse('geo:200,400'), isA<TextPayload>());
    });
  });

  group('retail codes', () {
    test('a one-dimensional symbol is always a product code', () {
      final payload = parse('6291041500213', BarcodeFormat.ean13) as ProductPayload;
      expect(payload.raw, '6291041500213');
      expect(payload.kind, PayloadKind.product);
    });

    test('a number inside a QR code stays text', () {
      expect(parse('6291041500213'), isA<TextPayload>());
    });
  });

  test('empty input is still a payload', () {
    expect(parse('   '), isA<TextPayload>());
  });
}
