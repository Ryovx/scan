import '../model/contact_card.dart';

/// Reads the contact payload (vCard 2.1 through 4.0) that phones and business
/// cards carry. Only the fields a person can act on are kept.
abstract final class VCard {
  static ContactCard? parse(String input) {
    final lines = _unfold(input);
    if (lines.isEmpty) return null;

    String? formattedName;
    String? familyName;
    String? givenName;
    String? organization;
    String? jobTitle;
    String? note;
    final phones = <ContactField>[];
    final emails = <ContactField>[];
    final websites = <ContactField>[];

    for (final line in lines) {
      final colon = line.indexOf(':');
      if (colon <= 0) continue;

      final head = line.substring(0, colon);
      final value = _unescape(line.substring(colon + 1)).trim();
      if (value.isEmpty) continue;

      final parts = head.split(';');
      final property = parts.first.split('.').last.toUpperCase();
      final label = _label(parts.skip(1));

      switch (property) {
        case 'FN':
          formattedName = value;
        case 'N':
          final components = value.split(';');
          if (components.isNotEmpty) familyName = _clean(components[0]);
          if (components.length > 1) givenName = _clean(components[1]);
        case 'ORG':
          organization = _clean(value.split(';').first);
        case 'TITLE':
          jobTitle = value;
        case 'NOTE':
          note = value;
        case 'TEL':
          phones.add(ContactField(value, label));
        case 'EMAIL':
          emails.add(ContactField(value, label));
        case 'URL':
          websites.add(ContactField(value, label));
      }
    }

    final card = ContactCard(
      formattedName: formattedName,
      familyName: familyName,
      givenName: givenName,
      organization: organization,
      jobTitle: jobTitle,
      note: note,
      phones: phones,
      emails: emails,
      websites: websites,
    );
    return card.isEmpty ? null : card;
  }

  static List<String> _unfold(String input) {
    final raw = input.replaceAll('\r\n', '\n').replaceAll('\r', '\n').split('\n');
    final lines = <String>[];
    for (final line in raw) {
      if (line.isEmpty) continue;
      if ((line.startsWith(' ') || line.startsWith('\t')) && lines.isNotEmpty) {
        lines[lines.length - 1] = lines.last + line.substring(1);
        continue;
      }
      lines.add(line);
    }
    return lines;
  }

  static String? _label(Iterable<String> parameters) {
    for (final parameter in parameters) {
      final upper = parameter.toUpperCase();
      if (upper.startsWith('TYPE=')) {
        final value = parameter.substring(5).split(',').first.trim();
        if (value.isNotEmpty) return value[0].toUpperCase() + value.substring(1).toLowerCase();
      }
    }
    return null;
  }

  static String? _clean(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String _unescape(String value) => value
      .replaceAll(r'\n', '\n')
      .replaceAll(r'\N', '\n')
      .replaceAll(r'\,', ',')
      .replaceAll(r'\;', ';')
      .replaceAll(r'\\', r'\');
}
