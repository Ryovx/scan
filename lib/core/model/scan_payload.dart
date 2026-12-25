import 'package:mobile_scanner/mobile_scanner.dart';

import 'contact_card.dart';

/// The kinds of thing a scanned symbol can turn out to be.
enum PayloadKind { link, wifi, contact, email, phone, sms, location, product, text }

/// A scanned symbol, read and interpreted.
///
/// Each variant carries the fields its screen needs, so the interface never
/// re-parses a string to draw itself.
sealed class ScanPayload {
  const ScanPayload({required this.raw, required this.format});

  final String raw;
  final BarcodeFormat format;

  PayloadKind get kind;

  /// A single line that names this result in a list. Data, not interface copy,
  /// so it reads the same in every language.
  String get headline;

  String get _oneLine => raw.replaceAll(RegExp(r'\s+'), ' ').trim();
}

final class LinkPayload extends ScanPayload {
  const LinkPayload({required super.raw, required super.format, required this.uri});

  final Uri uri;

  bool get isSecure => uri.scheme == 'https';

  @override
  PayloadKind get kind => PayloadKind.link;

  @override
  String get headline => uri.host.isNotEmpty ? uri.host : raw;
}

final class WifiPayload extends ScanPayload {
  const WifiPayload({
    required super.raw,
    required super.format,
    required this.ssid,
    this.password,
    this.security,
    this.hidden = false,
  });

  final String ssid;
  final String? password;

  /// The security type exactly as the code stated it, or null for an open
  /// network. Shown as given rather than translated, because it is a
  /// technical value a person may need to match.
  final String? security;
  final bool hidden;

  bool get isOpen => password == null || password!.isEmpty;

  @override
  PayloadKind get kind => PayloadKind.wifi;

  @override
  String get headline => ssid;
}

final class ContactPayload extends ScanPayload {
  const ContactPayload({required super.raw, required super.format, required this.card});

  final ContactCard card;

  @override
  PayloadKind get kind => PayloadKind.contact;

  @override
  String get headline => card.displayName ?? raw;
}

final class EmailPayload extends ScanPayload {
  const EmailPayload({required super.raw, required super.format, required this.address, this.subject, this.body});

  final String address;
  final String? subject;
  final String? body;

  @override
  PayloadKind get kind => PayloadKind.email;

  @override
  String get headline => address;
}

final class PhonePayload extends ScanPayload {
  const PhonePayload({required super.raw, required super.format, required this.number});

  final String number;

  @override
  PayloadKind get kind => PayloadKind.phone;

  @override
  String get headline => number;
}

final class SmsPayload extends ScanPayload {
  const SmsPayload({required super.raw, required super.format, required this.number, this.body});

  final String number;
  final String? body;

  @override
  PayloadKind get kind => PayloadKind.sms;

  @override
  String get headline => number;
}

final class LocationPayload extends ScanPayload {
  const LocationPayload({required super.raw, required super.format, required this.latitude, required this.longitude, this.label});

  final double latitude;
  final double longitude;
  final String? label;

  @override
  PayloadKind get kind => PayloadKind.location;

  @override
  String get headline => label ?? '$latitude, $longitude';
}

/// A retail or logistics symbol: the number is the payload.
final class ProductPayload extends ScanPayload {
  const ProductPayload({required super.raw, required super.format});

  @override
  PayloadKind get kind => PayloadKind.product;

  @override
  String get headline => raw;
}

final class TextPayload extends ScanPayload {
  const TextPayload({required super.raw, required super.format});

  @override
  PayloadKind get kind => PayloadKind.text;

  @override
  String get headline => _oneLine;
}
