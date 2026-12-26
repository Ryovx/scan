import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../app/scope.dart';
import '../../../core/barcode/compose/qr_content.dart';
import '../../../l10n/app_localizations.dart';
import '../widgets/code_preview.dart';
import 'qr_artwork.dart';
import 'qr_kind.dart';
import 'qr_style.dart';

class QrView extends StatefulWidget {
  const QrView({super.key, this.initialKind = QrKind.link});

  final QrKind initialKind;

  @override
  State<QrView> createState() => _QrViewState();
}

class _QrViewState extends State<QrView> {
  final Map<String, TextEditingController> _fields = {};

  late QrKind _kind = widget.initialKind;
  WifiSecurity _security = WifiSecurity.wpa;
  bool _hidden = false;
  int _minutes = 60;
  late DateTime _start;
  QrStyle _style = const QrStyle();
  ui.Image? _logo;
  bool _styling = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _start = DateTime(now.year, now.month, now.day, now.hour).add(const Duration(hours: 1));
  }

  @override
  void dispose() {
    for (final controller in _fields.values) {
      controller.dispose();
    }
    super.dispose();
  }

  TextEditingController _controller(String key) => _fields.putIfAbsent(key, TextEditingController.new);

  String _text(String key) => _controller(key).text;

  QrDraft get _draft => switch (_kind) {
        QrKind.link => LinkDraft(_text('address')),
        QrKind.text => TextDraft(_text('text')),
        QrKind.wifi => WifiDraft(
            ssid: _text('ssid'),
            password: _text('password'),
            security: _security,
            hidden: _hidden,
          ),
        QrKind.contact => ContactDraft(
            firstName: _text('firstName'),
            lastName: _text('lastName'),
            organization: _text('organization'),
            title: _text('title'),
            phone: _text('phone'),
            email: _text('email'),
            website: _text('website'),
            note: _text('note'),
          ),
        QrKind.email => EmailDraft(address: _text('address'), subject: _text('subject'), body: _text('body')),
        QrKind.phone => PhoneDraft(_text('number')),
        QrKind.sms => SmsDraft(number: _text('number'), message: _text('message')),
        QrKind.whatsapp => WhatsAppDraft(number: _text('number'), message: _text('message')),
        QrKind.location => LocationDraft(
            latitude: double.tryParse(_text('latitude').trim()) ?? 100,
            longitude: double.tryParse(_text('longitude').trim()) ?? 200,
            label: _text('label'),
          ),
        QrKind.event => EventDraft(
            title: _text('title'),
            location: _text('place'),
            start: _start,
            end: _start.add(Duration(minutes: _minutes)),
          ),
        QrKind.otp => OneTimePasswordDraft(issuer: _text('issuer'), account: _text('account'), secret: _text('secret')),
        QrKind.crypto => CryptoDraft(address: _text('address'), amount: _text('amount'), label: _text('label')),
      };

  Future<void> _pickLogo() async {
    final path = await AppScope.of(context).system.pickImage();
    if (path == null) return;
    final bytes = await File(path).readAsBytes();
    final image = await decodeLogo(bytes);
    if (image == null) return;
    setState(() {
      _logo = image;
      _style = _style.copyWith(logo: bytes);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final payload = _draft.payload;
    final image = payload == null ? null : qrImageFor(payload, withLogo: _style.logo != null);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        DropdownButtonFormField<QrKind>(
          initialValue: _kind,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.qrKind, border: const OutlineInputBorder()),
          items: [
            for (final kind in QrKind.values)
              DropdownMenuItem(
                value: kind,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(kind.icon, size: 20),
                    const SizedBox(width: 12),
                    Flexible(child: Text(kind.label(l10n), overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ),
          ],
          onChanged: (value) => setState(() => _kind = value ?? _kind),
        ),
        const SizedBox(height: 18),
        ..._form(l10n),
        const SizedBox(height: 4),
        _stylePanel(l10n),
        const SizedBox(height: 14),
        CodePreview(
          preview: payload == null || image == null ? null : QrArtwork(image: image, style: _style, logo: _logo),
          payload: payload,
          fileName: 'ryovx-scan-qr',
        ),
        const SizedBox(height: 18),
        Text(l10n.generateNote, style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
      ],
    );
  }

  List<Widget> _form(AppLocalizations l10n) => switch (_kind) {
        QrKind.link => [
            _field('address', l10n.linkAddress, keyboard: TextInputType.url),
          ],
        QrKind.text => [
            _field('text', l10n.textContent, maxLines: 4),
          ],
        QrKind.wifi => [
            _field('ssid', l10n.wifiNetwork),
            _field('password', l10n.wifiPassword),
            _securityChoice(l10n),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _hidden,
              onChanged: (value) => setState(() => _hidden = value),
              title: Text(l10n.wifiHidden),
            ),
          ],
        QrKind.contact => [
            _field('firstName', l10n.fieldFirstName, textCapitalization: TextCapitalization.words),
            _field('lastName', l10n.fieldLastName, textCapitalization: TextCapitalization.words),
            _field('organization', l10n.contactOrganization, textCapitalization: TextCapitalization.words),
            _field('title', l10n.contactJobTitle, textCapitalization: TextCapitalization.words),
            _field('phone', l10n.contactPhone, keyboard: TextInputType.phone),
            _field('email', l10n.contactEmail, keyboard: TextInputType.emailAddress),
            _field('website', l10n.contactWebsite, keyboard: TextInputType.url),
            _field('note', l10n.contactNote, maxLines: 3),
          ],
        QrKind.email => [
            _field('address', l10n.contactEmail, keyboard: TextInputType.emailAddress),
            _field('subject', l10n.fieldSubject),
            _field('body', l10n.fieldMessage, maxLines: 3),
          ],
        QrKind.phone => [
            _field('number', l10n.contactPhone, keyboard: TextInputType.phone),
          ],
        QrKind.sms => [
            _field('number', l10n.contactPhone, keyboard: TextInputType.phone),
            _field('message', l10n.fieldMessage, maxLines: 3),
          ],
        QrKind.whatsapp => [
            _field('number', l10n.contactPhone, keyboard: TextInputType.phone),
            _field('message', l10n.fieldMessage, maxLines: 3),
          ],
        QrKind.location => [
            Row(
              children: [
                Expanded(child: _field('latitude', l10n.fieldLatitude, keyboard: const TextInputType.numberWithOptions(decimal: true, signed: true))),
                const SizedBox(width: 12),
                Expanded(child: _field('longitude', l10n.fieldLongitude, keyboard: const TextInputType.numberWithOptions(decimal: true, signed: true))),
              ],
            ),
            _field('label', l10n.fieldLabel),
          ],
        QrKind.event => [
            _field('title', l10n.fieldTitle),
            _field('place', l10n.fieldPlace),
            _dateRow(l10n),
            _durationRow(l10n),
          ],
        QrKind.otp => [
            _field('issuer', l10n.fieldIssuer),
            _field('account', l10n.fieldAccount),
            _field('secret', l10n.fieldSecret, maxLines: 2),
          ],
        QrKind.crypto => [
            _field('address', l10n.linkAddress),
            _field('amount', l10n.fieldAmount, keyboard: const TextInputType.numberWithOptions(decimal: true)),
            _field('label', l10n.fieldLabel),
          ],
      };

  Widget _stylePanel(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(bottom: 12),
          initiallyExpanded: _styling,
          onExpansionChanged: (value) => setState(() => _styling = value),
          title: Text(l10n.qrStyle),
          subtitle: Text(
            _style.isPlain ? l10n.qrStylePlain : l10n.qrStyleCustom,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          children: [
            _styleLabel(l10n.qrStyleShape),
            Wrap(
              spacing: 8,
              children: [
                for (final shape in QrShape.values)
                  ChoiceChip(
                    label: Text(_shapeLabel(l10n, shape)),
                    selected: _style.shape == shape,
                    onSelected: (_) => setState(() => _style = _style.copyWith(shape: shape)),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            _styleLabel(l10n.qrStyleColour),
            _swatches(selected: _style.foreground, onPick: (colour) => setState(() => _style = _style.copyWith(foreground: colour))),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _style.gradientEnd != null,
              onChanged: (value) => setState(() {
                _style = value ? _style.copyWith(gradientEnd: qrPalette[1]) : _style.copyWith(clearGradient: true);
              }),
              title: Text(l10n.qrStyleGradient),
            ),
            if (_style.gradientEnd != null)
              _swatches(
                selected: _style.gradientEnd!,
                onPick: (colour) => setState(() => _style = _style.copyWith(gradientEnd: colour)),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickLogo,
                    icon: const Icon(Icons.image_outlined, size: 18),
                    label: Text(_style.logo == null ? l10n.qrStyleLogoChoose : l10n.qrStyleLogoChange),
                  ),
                ),
                if (_style.logo != null) ...[
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => setState(() {
                      _logo = null;
                      _style = _style.copyWith(clearLogo: true);
                    }),
                    tooltip: l10n.qrStyleLogoRemove,
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            Text(
              l10n.qrStyleNote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }

  Widget _styleLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge),
    );
  }

  Widget _swatches({required Color selected, required ValueChanged<Color> onPick}) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final colour in qrPalette)
          Semantics(
            button: true,
            selected: colour == selected,
            label: AppLocalizations.of(context).qrStyleColour,
            onTap: () => onPick(colour),
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () => onPick(colour),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: colour,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colour == selected ? Theme.of(context).colorScheme.primary : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  String _shapeLabel(AppLocalizations l10n, QrShape shape) => switch (shape) {
        QrShape.square => l10n.qrStyleSquare,
        QrShape.rounded => l10n.qrStyleRounded,
        QrShape.dots => l10n.qrStyleDots,
        QrShape.diamond => l10n.qrStyleDiamond,
      };

  Widget _field(
    String key,
    String label, {
    TextInputType? keyboard,
    int maxLines = 1,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: _controller(key),
        keyboardType: keyboard,
        maxLines: maxLines,
        textCapitalization: textCapitalization,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  Widget _securityChoice(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SegmentedButton<WifiSecurity>(
          showSelectedIcon: false,
          segments: [
            const ButtonSegment(value: WifiSecurity.wpa, label: Text('WPA')),
            const ButtonSegment(value: WifiSecurity.wep, label: Text('WEP')),
            ButtonSegment(value: WifiSecurity.open, label: Text(l10n.qrWifiOpen)),
          ],
          selected: {_security},
          onSelectionChanged: (selection) => setState(() => _security = selection.first),
        ),
      ),
    );
  }

  Widget _dateRow(AppLocalizations l10n) {
    final localizations = MaterialLocalizations.of(context);
    final date = localizations.formatMediumDate(_start);
    final time = localizations.formatTimeOfDay(TimeOfDay.fromDateTime(_start));
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today_rounded, size: 18),
              label: Text(date, overflow: TextOverflow.ellipsis),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _pickTime,
              icon: const Icon(Icons.schedule_rounded, size: 18),
              label: Text(time, overflow: TextOverflow.ellipsis),
            ),
          ),
        ],
      ),
    );
  }

  Widget _durationRow(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Wrap(
        spacing: 8,
        children: [
          for (final minutes in const [30, 60, 90, 120])
            ChoiceChip(
              label: Text(l10n.fieldDurationMinutes(minutes)),
              selected: _minutes == minutes,
              onSelected: (_) => setState(() => _minutes = minutes),
            ),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _start,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      _start = DateTime(picked.year, picked.month, picked.day, _start.hour, _start.minute);
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_start));
    if (picked == null) return;
    setState(() {
      _start = DateTime(_start.year, _start.month, _start.day, picked.hour, picked.minute);
    });
  }
}
