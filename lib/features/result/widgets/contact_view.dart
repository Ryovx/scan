import 'package:flutter/material.dart';

import '../../../core/barcode/model/scan_payload.dart';
import '../../../l10n/app_localizations.dart';
import 'detail_panel.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key, required this.payload});

  final ContactPayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final card = payload.card;
    final rows = <Widget>[];

    if (card.organization != null) rows.add(DetailRow(label: l10n.contactOrganization, value: card.organization!));
    if (card.jobTitle != null) rows.add(DetailRow(label: l10n.contactJobTitle, value: card.jobTitle!));
    for (final field in card.phones) {
      rows.add(DetailRow(label: _labelled(l10n.contactPhone, field.label), value: field.value, mono: true));
    }
    for (final field in card.emails) {
      rows.add(DetailRow(label: _labelled(l10n.contactEmail, field.label), value: field.value, mono: true));
    }
    for (final field in card.websites) {
      rows.add(DetailRow(label: l10n.contactWebsite, value: field.value, mono: true));
    }
    if (card.note != null) rows.add(DetailRow(label: l10n.contactNote, value: card.note!, copyable: true));

    return DetailPanel(children: rows);
  }

  String _labelled(String base, String? label) => label == null ? base : '$base · $label';
}
