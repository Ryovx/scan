import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:ryovx_scan/core/barcode/compose/qr_content.dart';
import 'package:ryovx_scan/core/barcode/model/scan_payload.dart';
import 'package:ryovx_scan/core/barcode/parse/payload_parser.dart';

ScanPayload read(String payload) => PayloadParser.parse(payload, BarcodeFormat.qrCode);

void main() {
  group('link', () {
    test('adds https to a bare address', () {
      expect(const LinkDraft('ryovx.cc.cd').payload, 'https://ryovx.cc.cd');
    });

    test('keeps a full address', () {
      expect(const LinkDraft('https://ryovx.cc.cd/scan?id=42').payload, 'https://ryovx.cc.cd/scan?id=42');
    });

    test('refuses anything that is not a web address', () {
      expect(const LinkDraft('').payload, isNull);
      expect(const LinkDraft('ftp://ryovx.cc.cd').payload, isNull);
      expect(const LinkDraft('not a link').payload, isNull);
    });

    test('reads back as a link', () {
      final payload = read(const LinkDraft('ryovx.cc.cd/scan').payload!);
      expect(payload, isA<LinkPayload>());
      expect((payload as LinkPayload).uri.host, 'ryovx.cc.cd');
    });
  });

  group('wifi', () {
    test('writes the fields a reader expects', () {
      expect(
        const WifiDraft(ssid: 'Ryovx Studio', password: 'cairo2026!').payload,
        'WIFI:S:Ryovx Studio;T:WPA;P:cairo2026!;;',
      );
    });

    test('escapes the characters that separate fields', () {
      expect(
        const WifiDraft(ssid: 'a;b,c:d', password: r'p\w').payload,
        r'WIFI:S:a\;b\,c\:d;T:WPA;P:p\\w;;',
      );
    });

    test('marks a hidden network and an open one', () {
      expect(
        const WifiDraft(ssid: 'Attic', password: 'secret123', hidden: true).payload,
        'WIFI:S:Attic;T:WPA;P:secret123;H:true;;',
      );
      expect(const WifiDraft(ssid: 'Cafe', security: WifiSecurity.open).payload, 'WIFI:S:Cafe;T:nopass;;');
    });

    test('refuses a missing name or a missing password', () {
      expect(const WifiDraft(ssid: '  ').payload, isNull);
      expect(const WifiDraft(ssid: 'Ryovx').payload, isNull);
    });

    test('reads back as a network', () {
      final payload = read(const WifiDraft(ssid: 'Ryovx Studio', password: 'cairo2026!').payload!);
      expect(payload, isA<WifiPayload>());
      expect((payload as WifiPayload).ssid, 'Ryovx Studio');
      expect(payload.password, 'cairo2026!');
    });
  });

  group('contact', () {
    const draft = ContactDraft(
      firstName: 'AbdulRahman',
      lastName: 'Muhammad',
      organization: 'Ryovx',
      title: 'Founder',
      phone: '+201202796489',
      email: 'bedob3401@gmail.com',
      website: 'https://ryovx.cc.cd',
      note: 'Cairo',
    );

    test('writes a version 3 card with the fields that were filled', () {
      final payload = draft.payload!;
      expect(payload, startsWith('BEGIN:VCARD\nVERSION:3.0'));
      expect(payload, contains('FN:AbdulRahman Muhammad'));
      expect(payload, contains('ORG:Ryovx'));
      expect(payload, contains('TEL;TYPE=CELL:+201202796489'));
      expect(payload, endsWith('END:VCARD'));
    });

    test('needs a name', () {
      expect(const ContactDraft(organization: 'Ryovx').payload, isNull);
    });

    test('reads back as a contact', () {
      final payload = read(draft.payload!);
      expect(payload, isA<ContactPayload>());
      final card = (payload as ContactPayload).card;
      expect(card.displayName, 'AbdulRahman Muhammad');
      expect(card.organization, 'Ryovx');
    });
  });

  group('email, phone and messages', () {
    test('carries a subject and a body', () {
      final payload = const EmailDraft(address: 'bedob3401@gmail.com', subject: 'Quote', body: 'One scan').payload!;
      expect(payload, 'mailto:bedob3401@gmail.com?subject=Quote&body=One%20scan');
      final read = PayloadParser.parse(payload, BarcodeFormat.qrCode) as EmailPayload;
      expect(read.address, 'bedob3401@gmail.com');
      expect(read.subject, 'Quote');
      expect(read.body, 'One scan');
    });

    test('refuses a malformed address', () {
      expect(const EmailDraft(address: 'bedob3401').payload, isNull);
      expect(const EmailDraft(address: 'two words@example.com').payload, isNull);
    });

    test('keeps a dialable number', () {
      expect(const PhoneDraft('+20 120 279 6489').payload, 'tel:+201202796489');
      expect(const PhoneDraft('12').payload, isNull);
      expect(PayloadParser.parse('tel:+201202796489', BarcodeFormat.qrCode), isA<PhonePayload>());
    });

    test('writes a message with and without text', () {
      expect(const SmsDraft(number: '+201202796489').payload, 'SMSTO:+201202796489');
      expect(
        const SmsDraft(number: '+201202796489', message: 'On my way').payload,
        'SMSTO:+201202796489:On%20my%20way',
      );
      final read = PayloadParser.parse('SMSTO:+201202796489:On%20my%20way', BarcodeFormat.qrCode) as SmsPayload;
      expect(read.number, '+201202796489');
      expect(read.body, 'On my way');
    });

    test('writes a WhatsApp link without the plus', () {
      expect(
        const WhatsAppDraft(number: '+20 120 279 6489', message: 'Hello').payload,
        'https://wa.me/201202796489?text=Hello',
      );
    });
  });

  group('location', () {
    test('writes coordinates and a label', () {
      expect(const LocationDraft(latitude: 30.0444, longitude: 31.2357).payload, 'geo:30.0444,31.2357');
      expect(
        const LocationDraft(latitude: 30.0444, longitude: 31.2357, label: 'Tahrir Square').payload,
        'geo:30.0444,31.2357?q=30.0444,31.2357(Tahrir%20Square)',
      );
    });

    test('refuses coordinates off the planet', () {
      expect(const LocationDraft(latitude: 91, longitude: 0).payload, isNull);
    });

    test('reads back as a place', () {
      final payload = read(const LocationDraft(latitude: 30.0444, longitude: 31.2357).payload!) as LocationPayload;
      expect(payload.latitude, closeTo(30.0444, 0.0001));
      expect(payload.longitude, closeTo(31.2357, 0.0001));
    });
  });

  group('event', () {
    test('writes a dated calendar entry', () {
      final draft = EventDraft(
        title: 'Design review',
        location: 'Ryovx Studio',
        start: DateTime.utc(2027, 1, 4, 9),
        end: DateTime.utc(2027, 1, 4, 10),
      );
      expect(
        draft.payload,
        'BEGIN:VEVENT\nSUMMARY:Design review\nLOCATION:Ryovx Studio\nDTSTART:20270104T090000Z\nDTEND:20270104T100000Z\nEND:VEVENT',
      );
    });

    test('refuses an entry that ends before it starts', () {
      final draft = EventDraft(title: 'Nowhere', start: DateTime.utc(2027, 1, 4, 10), end: DateTime.utc(2027, 1, 4, 9));
      expect(draft.payload, isNull);
    });
  });

  group('one-time password', () {
    test('writes the key an authenticator expects', () {
      final payload = const OneTimePasswordDraft(
        issuer: 'Ryovx',
        account: 'bedob3401@gmail.com',
        secret: 'JBSWY3DPEHPK3PXP',
      ).payload;
      expect(payload, 'otpauth://totp/Ryovx%3Abedob3401%40gmail.com?secret=JBSWY3DPEHPK3PXP&issuer=Ryovx&algorithm=SHA1&digits=6&period=30');
    });

    test('refuses a key that is not base32', () {
      expect(const OneTimePasswordDraft(issuer: 'Ryovx', account: 'a@b.cd', secret: 'not base32!').payload, isNull);
      expect(const OneTimePasswordDraft(issuer: 'Ryovx', account: 'a@b.cd', secret: 'SHORT').payload, isNull);
    });
  });

  group('crypto address', () {
    test('writes an address with an amount', () {
      expect(
        const CryptoDraft(address: 'bc1qexampleaddress', amount: '0.005').payload,
        'bitcoin:bc1qexampleaddress?amount=0.005',
      );
    });

    test('refuses an empty address', () {
      expect(const CryptoDraft(address: '  ').payload, isNull);
    });
  });

  test('text needs something in it', () {
    expect(const TextDraft('  ').payload, isNull);
    expect(const TextDraft('Gate 4').payload, 'Gate 4');
  });
}
