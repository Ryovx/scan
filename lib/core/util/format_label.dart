import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../model/scan_payload.dart';

import '../../l10n/app_localizations.dart';

/// The name of the symbol a person just scanned. Standards keep their own
/// names in every language; only "QR code" is written out in words.
String formatLabel(AppLocalizations l10n, BarcodeFormat format) => switch (format) {
      BarcodeFormat.qrCode || BarcodeFormat.microQrCode => l10n.formatQr,
      BarcodeFormat.aztec => 'Aztec',
      BarcodeFormat.dataMatrix => 'Data Matrix',
      BarcodeFormat.pdf417 => 'PDF417',
      BarcodeFormat.code128 => 'Code 128',
      BarcodeFormat.code39 => 'Code 39',
      BarcodeFormat.code93 => 'Code 93',
      BarcodeFormat.codabar => 'Codabar',
      BarcodeFormat.ean13 => 'EAN-13',
      BarcodeFormat.ean8 => 'EAN-8',
      BarcodeFormat.itf2of5 || BarcodeFormat.itf14 => 'ITF',
      BarcodeFormat.upcA => 'UPC-A',
      BarcodeFormat.upcE => 'UPC-E',
      _ => l10n.formatCode,
    };

/// The name of the result screen for a scanned payload.
String payloadKindLabel(AppLocalizations l10n, PayloadKind kind) => switch (kind) {
      PayloadKind.link => l10n.typeLink,
      PayloadKind.wifi => l10n.typeWifi,
      PayloadKind.contact => l10n.typeContact,
      PayloadKind.email => l10n.typeEmail,
      PayloadKind.phone => l10n.typePhone,
      PayloadKind.sms => l10n.typeSms,
      PayloadKind.location => l10n.typeLocation,
      PayloadKind.product => l10n.typeProduct,
      PayloadKind.text => l10n.typeText,
    };

/// The icon that stands for a payload kind, in lists and headers.
IconData payloadKindIcon(PayloadKind kind) => switch (kind) {
      PayloadKind.link => Icons.link_rounded,
      PayloadKind.wifi => Icons.wifi_rounded,
      PayloadKind.contact => Icons.person_outline_rounded,
      PayloadKind.email => Icons.alternate_email_rounded,
      PayloadKind.phone => Icons.call_outlined,
      PayloadKind.sms => Icons.sms_outlined,
      PayloadKind.location => Icons.place_outlined,
      PayloadKind.product => Icons.qr_code_2_rounded,
      PayloadKind.text => Icons.notes_rounded,
    };
