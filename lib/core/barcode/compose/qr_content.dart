sealed class QrDraft {
  const QrDraft();

  String? get payload;
}

enum WifiSecurity {
  wpa('WPA'),
  wep('WEP'),
  open('nopass');

  const WifiSecurity(this.token);

  final String token;
}

final class TextDraft extends QrDraft {
  const TextDraft(this.text);

  final String text;

  @override
  String? get payload => text.trim().isEmpty ? null : text;
}

final class LinkDraft extends QrDraft {
  const LinkDraft(this.address);

  final String address;

  @override
  String? get payload {
    final value = address.trim();
    if (value.isEmpty || value.contains(' ')) return null;
    final withScheme = value.contains('://') ? value : 'https://$value';
    final uri = Uri.tryParse(withScheme);
    if (uri == null || uri.host.isEmpty) return null;
    if (uri.scheme != 'http' && uri.scheme != 'https') return null;
    return uri.toString();
  }
}

final class WifiDraft extends QrDraft {
  const WifiDraft({
    required this.ssid,
    this.password = '',
    this.security = WifiSecurity.wpa,
    this.hidden = false,
  });

  final String ssid;
  final String password;
  final WifiSecurity security;
  final bool hidden;

  @override
  String? get payload {
    final name = ssid.trim();
    if (name.isEmpty) return null;
    if (security != WifiSecurity.open && password.isEmpty) return null;
    final buffer = StringBuffer('WIFI:S:${_escapeWifi(name)};T:${security.token};');
    if (security != WifiSecurity.open) buffer.write('P:${_escapeWifi(password)};');
    if (hidden) buffer.write('H:true;');
    buffer.write(';');
    return buffer.toString();
  }
}

final class ContactDraft extends QrDraft {
  const ContactDraft({
    this.firstName = '',
    this.lastName = '',
    this.organization = '',
    this.title = '',
    this.phone = '',
    this.email = '',
    this.website = '',
    this.note = '',
  });

  final String firstName;
  final String lastName;
  final String organization;
  final String title;
  final String phone;
  final String email;
  final String website;
  final String note;

  String get _fullName => [firstName.trim(), lastName.trim()].where((part) => part.isNotEmpty).join(' ');

  @override
  String? get payload {
    final name = _fullName;
    if (name.isEmpty) return null;
    final lines = <String>[
      'BEGIN:VCARD',
      'VERSION:3.0',
      'N:${_escapeVCard(lastName.trim())};${_escapeVCard(firstName.trim())};;;',
      'FN:${_escapeVCard(name)}',
      if (organization.trim().isNotEmpty) 'ORG:${_escapeVCard(organization.trim())}',
      if (title.trim().isNotEmpty) 'TITLE:${_escapeVCard(title.trim())}',
      if (phone.trim().isNotEmpty) 'TEL;TYPE=CELL:${_escapeVCard(phone.trim())}',
      if (email.trim().isNotEmpty) 'EMAIL:${_escapeVCard(email.trim())}',
      if (website.trim().isNotEmpty) 'URL:${_escapeVCard(website.trim())}',
      if (note.trim().isNotEmpty) 'NOTE:${_escapeVCard(note.trim())}',
      'END:VCARD',
    ];
    return lines.join('\n');
  }
}

final class EmailDraft extends QrDraft {
  const EmailDraft({required this.address, this.subject = '', this.body = ''});

  final String address;
  final String subject;
  final String body;

  @override
  String? get payload {
    final target = address.trim();
    if (!_looksLikeAddress(target)) return null;
    final query = <String>[
      if (subject.trim().isNotEmpty) 'subject=${Uri.encodeComponent(subject.trim())}',
      if (body.trim().isNotEmpty) 'body=${Uri.encodeComponent(body.trim())}',
    ];
    return query.isEmpty ? 'mailto:$target' : 'mailto:$target?${query.join('&')}';
  }
}

final class PhoneDraft extends QrDraft {
  const PhoneDraft(this.number);

  final String number;

  @override
  String? get payload {
    final digits = _dialNumber(number);
    return digits == null ? null : 'tel:$digits';
  }
}

final class SmsDraft extends QrDraft {
  const SmsDraft({required this.number, this.message = ''});

  final String number;
  final String message;

  @override
  String? get payload {
    final digits = _dialNumber(number);
    if (digits == null) return null;
    final text = message.trim();
    return text.isEmpty ? 'SMSTO:$digits' : 'SMSTO:$digits:${Uri.encodeComponent(text)}';
  }
}

final class WhatsAppDraft extends QrDraft {
  const WhatsAppDraft({required this.number, this.message = ''});

  final String number;
  final String message;

  @override
  String? get payload {
    final digits = _dialNumber(number)?.replaceAll('+', '');
    if (digits == null) return null;
    final text = message.trim();
    final base = 'https://wa.me/$digits';
    return text.isEmpty ? base : '$base?text=${Uri.encodeComponent(text)}';
  }
}

final class LocationDraft extends QrDraft {
  const LocationDraft({required this.latitude, required this.longitude, this.label = ''});

  final double latitude;
  final double longitude;
  final String label;

  @override
  String? get payload {
    if (latitude.abs() > 90 || longitude.abs() > 180) return null;
    final coordinates = '${_coordinate(latitude)},${_coordinate(longitude)}';
    final name = label.trim();
    return name.isEmpty ? 'geo:$coordinates' : 'geo:$coordinates?q=$coordinates(${Uri.encodeComponent(name)})';
  }
}

final class EventDraft extends QrDraft {
  const EventDraft({required this.title, required this.start, required this.end, this.location = ''});

  final String title;
  final DateTime start;
  final DateTime end;
  final String location;

  @override
  String? get payload {
    final name = title.trim();
    if (name.isEmpty || !end.isAfter(start)) return null;
    return [
      'BEGIN:VEVENT',
      'SUMMARY:${_escapeVCard(name)}',
      if (location.trim().isNotEmpty) 'LOCATION:${_escapeVCard(location.trim())}',
      'DTSTART:${_ical(start)}',
      'DTEND:${_ical(end)}',
      'END:VEVENT',
    ].join('\n');
  }
}

final class OneTimePasswordDraft extends QrDraft {
  const OneTimePasswordDraft({required this.issuer, required this.account, required this.secret});

  final String issuer;
  final String account;
  final String secret;

  @override
  String? get payload {
    final key = secret.replaceAll(' ', '').toUpperCase();
    if (key.length < 16 || !RegExp(r'^[A-Z2-7]+$').hasMatch(key)) return null;
    final from = issuer.trim();
    final holder = account.trim();
    final label = from.isEmpty ? holder : '$from:$holder';
    if (label.isEmpty) return null;
    final query = <String>[
      'secret=$key',
      if (from.isNotEmpty) 'issuer=${Uri.encodeComponent(from)}',
      'algorithm=SHA1',
      'digits=6',
      'period=30',
    ];
    return 'otpauth://totp/${Uri.encodeComponent(label)}?${query.join('&')}';
  }
}

final class CryptoDraft extends QrDraft {
  const CryptoDraft({required this.address, this.amount = '', this.label = ''});

  final String address;
  final String amount;
  final String label;

  @override
  String? get payload {
    final target = address.trim();
    if (target.isEmpty || target.contains(' ')) return null;
    final query = <String>[
      if (amount.trim().isNotEmpty) 'amount=${Uri.encodeComponent(amount.trim())}',
      if (label.trim().isNotEmpty) 'label=${Uri.encodeComponent(label.trim())}',
    ];
    return query.isEmpty ? 'bitcoin:$target' : 'bitcoin:$target?${query.join('&')}';
  }
}

String _escapeWifi(String value) {
  final buffer = StringBuffer();
  for (final rune in value.runes) {
    final character = String.fromCharCode(rune);
    if (character == r'\' || character == ';' || character == ',' || character == ':' || character == '"') {
      buffer.write(r'\');
    }
    buffer.write(character);
  }
  return buffer.toString();
}

String _escapeVCard(String value) => value
    .replaceAll(r'\', r'\\')
    .replaceAll(';', r'\;')
    .replaceAll(',', r'\,')
    .replaceAll('\n', r'\n');

bool _looksLikeAddress(String value) =>
    value.contains('@') && !value.contains(' ') && value.indexOf('@') > 0 && value.lastIndexOf('.') > value.indexOf('@');

String? _dialNumber(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) return null;
  final digits = trimmed.replaceAll(RegExp(r'[^\d+]'), '');
  final body = digits.replaceAll('+', '');
  if (body.length < 3) return null;
  return digits;
}

String _coordinate(double value) {
  final text = value.toStringAsFixed(6);
  return text.contains('.') ? text.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '') : text;
}

String _ical(DateTime value) {
  final utc = value.toUtc();
  String two(int part) => part.toString().padLeft(2, '0');
  return '${utc.year}${two(utc.month)}${two(utc.day)}T${two(utc.hour)}${two(utc.minute)}${two(utc.second)}Z';
}
