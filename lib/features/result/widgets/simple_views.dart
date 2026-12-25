import 'package:flutter/material.dart';

import '../../../core/barcode/model/scan_payload.dart';
import '../../../l10n/app_localizations.dart';
import 'detail_panel.dart';

class EmailView extends StatelessWidget {
  const EmailView({super.key, required this.payload});

  final EmailPayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DetailPanel(
      children: [
        DetailRow(label: l10n.contactEmail, value: payload.address, mono: true),
        if (payload.subject != null) DetailRow(label: l10n.contactJobTitle, value: payload.subject!, copyable: true),
        if (payload.body != null) DetailText(text: payload.body!),
      ],
    );
  }
}

class PhoneView extends StatelessWidget {
  const PhoneView({super.key, required this.payload});

  final PhonePayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DetailPanel(children: [DetailRow(label: l10n.contactPhone, value: payload.number, mono: true)]);
  }
}

class SmsView extends StatelessWidget {
  const SmsView({super.key, required this.payload});

  final SmsPayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DetailPanel(
      children: [
        DetailRow(label: l10n.contactPhone, value: payload.number, mono: true),
        if (payload.body != null) DetailText(text: payload.body!),
      ],
    );
  }
}

class LocationView extends StatelessWidget {
  const LocationView({super.key, required this.payload});

  final LocationPayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DetailPanel(
      children: [
        if (payload.label != null) DetailRow(label: l10n.typeLocation, value: payload.label!),
        DetailRow(
          label: '${payload.latitude.toStringAsFixed(6)}, ${payload.longitude.toStringAsFixed(6)}',
          value: payload.raw,
          mono: true,
        ),
      ],
    );
  }
}

class ProductView extends StatelessWidget {
  const ProductView({super.key, required this.payload});

  final ProductPayload payload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DetailPanel(children: [DetailRow(label: l10n.productNumber, value: payload.raw, mono: true)]),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, size: 18, color: scheme.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.productNoLookup,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class TextView extends StatelessWidget {
  const TextView({super.key, required this.payload});

  final TextPayload payload;

  @override
  Widget build(BuildContext context) {
    return DetailPanel(children: [DetailText(text: payload.raw)]);
  }
}
