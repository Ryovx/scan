import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

enum QrKind { link, text, wifi, contact, email, phone, sms, whatsapp, location, event, otp, crypto }

extension QrKindLabel on QrKind {
  String label(AppLocalizations l10n) => switch (this) {
        QrKind.link => l10n.qrLink,
        QrKind.text => l10n.qrText,
        QrKind.wifi => l10n.qrWifi,
        QrKind.contact => l10n.qrContact,
        QrKind.email => l10n.qrEmail,
        QrKind.phone => l10n.qrPhone,
        QrKind.sms => l10n.qrSms,
        QrKind.whatsapp => l10n.qrWhatsapp,
        QrKind.location => l10n.qrLocation,
        QrKind.event => l10n.qrEvent,
        QrKind.otp => l10n.qrOtp,
        QrKind.crypto => l10n.qrCrypto,
      };

  IconData get icon => switch (this) {
        QrKind.link => Icons.link_rounded,
        QrKind.text => Icons.notes_rounded,
        QrKind.wifi => Icons.wifi_rounded,
        QrKind.contact => Icons.person_outline_rounded,
        QrKind.email => Icons.mail_outline_rounded,
        QrKind.phone => Icons.call_outlined,
        QrKind.sms => Icons.sms_outlined,
        QrKind.whatsapp => Icons.chat_bubble_outline_rounded,
        QrKind.location => Icons.place_outlined,
        QrKind.event => Icons.event_outlined,
        QrKind.otp => Icons.password_rounded,
        QrKind.crypto => Icons.currency_bitcoin_rounded,
      };
}
