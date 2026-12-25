import 'package:mobile_scanner/mobile_scanner.dart';

import '../model/contact_card.dart';
import '../model/scan_payload.dart';
import 'vcard.dart';
import 'wifi_code.dart';

/// Turns a raw symbol into the thing a person can act on.
///
/// Two-dimensional symbols carry typed payloads; one-dimensional symbols carry
/// a number and nothing else, so they are retail codes by definition.
abstract final class PayloadParser {
  static const Set<BarcodeFormat> _twoDimensional = {
    BarcodeFormat.qrCode,
    BarcodeFormat.microQrCode,
    BarcodeFormat.aztec,
    BarcodeFormat.dataMatrix,
    BarcodeFormat.pdf417,
  };

  static ScanPayload parse(String value, BarcodeFormat format) {
    if (!_twoDimensional.contains(format)) {
      return ProductPayload(raw: value, format: format);
    }

    final raw = value.trim();
    if (raw.isEmpty) return TextPayload(raw: value, format: format);

    final upper = raw.toUpperCase();
    if (upper.startsWith('WIFI:')) {
      final wifi = WifiCode.parse(raw);
      if (wifi != null) {
        return WifiPayload(
          raw: value,
          format: format,
          ssid: wifi.ssid,
          password: wifi.password,
          security: wifi.security,
          hidden: wifi.hidden,
        );
      }
    }
    if (upper.startsWith('BEGIN:VCARD')) {
      final ContactCard? card = VCard.parse(raw);
      if (card != null) return ContactPayload(raw: value, format: format, card: card);
    }
    if (upper.startsWith('MATMSG:')) {
      final email = _parseMatmsg(raw);
      if (email != null) return EmailPayload(raw: value, format: format, address: email.$1, subject: email.$2, body: email.$3);
    }
    if (upper.startsWith('MAILTO:')) {
      final email = _parseMailto(raw);
      if (email != null) return EmailPayload(raw: value, format: format, address: email.$1, subject: email.$2, body: email.$3);
    }
    if (upper.startsWith('TEL:')) {
      final number = _stripPrefix(raw);
      if (number.isNotEmpty) return PhonePayload(raw: value, format: format, number: number);
    }
    if (upper.startsWith('SMS:') || upper.startsWith('SMSTO:')) {
      final sms = _parseSms(raw);
      if (sms != null) return SmsPayload(raw: value, format: format, number: sms.$1, body: sms.$2);
    }
    if (upper.startsWith('GEO:')) {
      final location = _parseGeo(raw);
      if (location != null) {
        return LocationPayload(raw: value, format: format, latitude: location.$1, longitude: location.$2, label: location.$3);
      }
    }
    if (upper.startsWith('HTTP://') || upper.startsWith('HTTPS://')) {
      final uri = Uri.tryParse(raw);
      if (uri != null && uri.host.isNotEmpty) return LinkPayload(raw: value, format: format, uri: uri);
    }
    if (upper.startsWith('WWW.') && !raw.contains(' ')) {
      final uri = Uri.tryParse('https://$raw');
      if (uri != null && uri.host.isNotEmpty) return LinkPayload(raw: value, format: format, uri: uri);
    }
    return TextPayload(raw: value, format: format);
  }

  static String _stripPrefix(String value) {
    final separator = value.indexOf(':');
    return (separator < 0 ? value : value.substring(separator + 1)).trim();
  }

  static (String, String?, String?)? _parseMailto(String value) {
    final uri = Uri.tryParse(value.trim());
    if (uri == null) return null;
    final address = uri.path.trim();
    if (address.isEmpty || !address.contains('@')) return null;
    final subject = uri.queryParameters['subject'];
    final body = uri.queryParameters['body'];
    return (address, subject?.trim().isEmpty ?? true ? null : subject, body?.trim().isEmpty ?? true ? null : body);
  }

  static (String, String?, String?)? _parseMatmsg(String value) {
    final fields = <String, String>{};
    for (final part in _stripPrefix(value).split(';')) {
      final separator = part.indexOf(':');
      if (separator <= 0) continue;
      fields[part.substring(0, separator).toUpperCase()] = part.substring(separator + 1).trim();
    }
    final address = fields['TO'];
    if (address == null || !address.contains('@')) return null;
    return (address, fields['SUB'], fields['BODY']);
  }

  static (String, String?)? _parseSms(String value) {
    final upper = value.toUpperCase();
    final body = value.substring(value.indexOf(':') + 1);
    if (upper.startsWith('SMSTO:')) {
      final separator = body.indexOf(':');
      final number = (separator < 0 ? body : body.substring(0, separator)).trim();
      if (number.isEmpty) return null;
      final message = separator < 0 ? null : Uri.decodeComponent(body.substring(separator + 1)).trim();
      return (number, message?.isEmpty ?? true ? null : message);
    }
    final uri = Uri.tryParse(value.trim());
    final number = (uri?.path ?? body.split('?').first).trim();
    if (number.isEmpty) return null;
    final message = uri?.queryParameters['body'];
    return (number, message?.trim().isEmpty ?? true ? null : message);
  }

  static (double, double, String?)? _parseGeo(String value) {
    final body = _stripPrefix(value);
    final queryIndex = body.indexOf('?');
    final coordinates = (queryIndex < 0 ? body : body.substring(0, queryIndex)).split(',');
    if (coordinates.length < 2) return null;
    final latitude = double.tryParse(coordinates[0]);
    final longitude = double.tryParse(coordinates[1]);
    if (latitude == null || longitude == null) return null;
    if (latitude.abs() > 90 || longitude.abs() > 180) return null;
    String? label;
    if (queryIndex >= 0) {
      final query = Uri.splitQueryString(body.substring(queryIndex + 1))['q'];
      label = query?.trim().isEmpty ?? true ? null : query;
    }
    return (latitude, longitude, label);
  }
}
