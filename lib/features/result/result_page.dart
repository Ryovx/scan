import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../api/code_writer.dart';

import '../../app/scope.dart';
import '../../core/barcode/model/scan_payload.dart';
import '../../core/platform/external_actions.dart';
import '../../core/format/format_label.dart';
import '../../l10n/app_localizations.dart';
import 'widgets/contact_view.dart';
import 'widgets/link_view.dart';
import 'widgets/simple_views.dart';
import 'widgets/wifi_view.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.payload});

  final ScanPayload payload;

  static Route<void> route(ScanPayload payload) =>
      MaterialPageRoute<void>(builder: (_) => ResultPage(payload: payload));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(payloadKindLabel(l10n, payload.kind)),
        actions: [
          IconButton(
            tooltip: l10n.actionShareCode,
            icon: const Icon(Icons.qr_code_2_rounded),
            onPressed: () => _shareCode(context),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          children: [
            Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.14),
                    borderRadius: const BorderRadius.all(Radius.circular(18)),
                  ),
                  child: Icon(payloadKindIcon(payload.kind), color: scheme.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        payload.headline,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formatLabel(l10n, payload.format),
                        style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            _body(context),
            const SizedBox(height: 22),
            _actions(context),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final scope = AppScope.of(context);
    return switch (payload) {
      final LinkPayload link => LinkView(payload: link),
      final WifiPayload wifi => WifiView(
          payload: wifi,
          onOpenSettings: () => scope.system.openWifiSettings(),
        ),
      final ContactPayload contact => ContactView(payload: contact),
      final EmailPayload email => EmailView(payload: email),
      final PhonePayload phone => PhoneView(payload: phone),
      final SmsPayload sms => SmsView(payload: sms),
      final LocationPayload location => LocationView(payload: location),
      final ProductPayload product => ProductView(payload: product),
      final TextPayload text => TextView(payload: text),
    };
  }

  Widget _actions(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final primary = _primary(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (primary != null) primary,
        if (primary != null) const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _share(context),
                icon: const Icon(Icons.ios_share_rounded, size: 19),
                label: Text(l10n.actionShare),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _copy(context),
                icon: const Icon(Icons.copy_rounded, size: 19),
                label: Text(l10n.actionCopy),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget? _primary(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (payload) {
      final LinkPayload _ => FilledButton.icon(
          onPressed: () => _openLink(context),
          icon: const Icon(Icons.open_in_new_rounded, size: 19),
          label: Text(l10n.actionOpenLink),
        ),
      final WifiPayload wifi => FilledButton.icon(
          onPressed: () => _copy(context, wifi.password ?? wifi.ssid),
          icon: const Icon(Icons.key_rounded, size: 19),
          label: Text(wifi.password == null ? l10n.actionCopy : l10n.wifiCopyPassword),
        ),
      final ContactPayload _ => FilledButton.icon(
          onPressed: () => _share(context),
          icon: const Icon(Icons.person_add_alt_rounded, size: 19),
          label: Text(l10n.contactShare),
        ),
      final EmailPayload _ => FilledButton.icon(
          onPressed: () => _launch(context, _mailUri()),
          icon: const Icon(Icons.mail_outline_rounded, size: 19),
          label: Text(l10n.actionSendEmail),
        ),
      final PhonePayload _ => FilledButton.icon(
          onPressed: () => _launch(context, _telUri()),
          icon: const Icon(Icons.call_rounded, size: 19),
          label: Text(l10n.actionCall),
        ),
      final SmsPayload _ => FilledButton.icon(
          onPressed: () => _launch(context, _smsUri()),
          icon: const Icon(Icons.sms_outlined, size: 19),
          label: Text(l10n.actionSendMessage),
        ),
      final LocationPayload _ => FilledButton.icon(
          onPressed: () => _launch(context, _geoUri()),
          icon: const Icon(Icons.map_outlined, size: 19),
          label: Text(l10n.actionOpenMaps),
        ),
      final ProductPayload _ => FilledButton.icon(
          onPressed: () => _copy(context),
          icon: const Icon(Icons.copy_rounded, size: 19),
          label: Text(l10n.actionCopy),
        ),
      final TextPayload _ => FilledButton.icon(
          onPressed: () => _copy(context),
          icon: const Icon(Icons.copy_rounded, size: 19),
          label: Text(l10n.actionCopy),
        ),
    };
  }

  Uri _mailUri() {
    final email = payload as EmailPayload;
    return Uri(
      scheme: 'mailto',
      path: email.address,
      queryParameters: {
        if (email.subject != null) 'subject': email.subject,
        if (email.body != null) 'body': email.body,
      },
    );
  }

  Uri _telUri() => Uri(scheme: 'tel', path: (payload as PhonePayload).number);

  Uri _smsUri() {
    final sms = payload as SmsPayload;
    return Uri(
      scheme: 'sms',
      path: sms.number,
      queryParameters: {if (sms.body != null) 'body': sms.body},
    );
  }

  Uri _geoUri() {
    final location = payload as LocationPayload;
    final label = location.label;
    return Uri.parse(
      'geo:${location.latitude},${location.longitude}${label == null ? '' : '?q=${Uri.encodeComponent('${location.latitude},${location.longitude}($label)')}'}',
    );
  }

  Future<void> _openLink(BuildContext context) async {
    final link = payload as LinkPayload;
    if (!await confirmLink(context, link)) return;
    if (!context.mounted) return;
    await _launch(context, link.uri);
  }

  Future<void> _launch(BuildContext context, Uri uri) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final opened = await ExternalActions.open(uri);
    if (!opened) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.actionFailed)));
    }
  }

  Future<void> _copy(BuildContext context, [String? value]) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await ExternalActions.copy(value ?? payload.raw);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.actionCopied), duration: const Duration(seconds: 2)));
  }

  Future<void> _share(BuildContext context) => ExternalActions.share(payload.raw);

  Future<void> _shareCode(BuildContext context) async {
    final png = CodeWriter.qr(payload.raw);
    if (png == null) return;
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/ryovx-scan-code.png');
    await file.writeAsBytes(png);
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path, mimeType: 'image/png')]));
  }
}
