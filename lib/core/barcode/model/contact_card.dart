final class ContactField {
  const ContactField(this.value, [this.label]);

  final String value;
  final String? label;
}

final class ContactCard {
  const ContactCard({
    this.formattedName,
    this.familyName,
    this.givenName,
    this.organization,
    this.jobTitle,
    this.note,
    this.phones = const [],
    this.emails = const [],
    this.websites = const [],
  });

  final String? formattedName;
  final String? familyName;
  final String? givenName;
  final String? organization;
  final String? jobTitle;
  final String? note;
  final List<ContactField> phones;
  final List<ContactField> emails;
  final List<ContactField> websites;

  bool get isEmpty =>
      displayName == null &&
      organization == null &&
      jobTitle == null &&
      note == null &&
      phones.isEmpty &&
      emails.isEmpty &&
      websites.isEmpty;

  String? get displayName {
    final name = formattedName?.trim();
    if (name != null && name.isNotEmpty) return name;
    final parts = [givenName, familyName].whereType<String>().map((p) => p.trim()).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return organization?.trim().isEmpty ?? true ? null : organization;
    return parts.join(' ');
  }
}
