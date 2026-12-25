/// The fields of a `WIFI:` payload, in the order a person needs them.
typedef WifiFields = ({String ssid, String? password, String? security, bool hidden});

/// Reads the `WIFI:S:<name>;T:<type>;P:<password>;H:<hidden>;;` payload used by
/// the Wi-Fi joining codes printed on routers and in shops.
abstract final class WifiCode {
  static WifiFields? parse(String input) {
    final separator = input.indexOf(':');
    if (separator < 0) return null;

    final fields = <String, String>{};
    var key = StringBuffer();
    var value = StringBuffer();
    var inValue = false;
    final body = input.substring(separator + 1);

    for (var i = 0; i < body.length; i++) {
      final char = body[i];
      if (char == r'\' && i + 1 < body.length) {
        i++;
        (inValue ? value : key).write(body[i]);
        continue;
      }
      if (char == ';') {
        if (key.isNotEmpty) fields[key.toString().toUpperCase()] = value.toString();
        key = StringBuffer();
        value = StringBuffer();
        inValue = false;
        continue;
      }
      if (char == ':' && !inValue) {
        inValue = true;
        continue;
      }
      (inValue ? value : key).write(char);
    }
    if (key.isNotEmpty) fields[key.toString().toUpperCase()] = value.toString();

    final ssid = fields['S']?.trim();
    if (ssid == null || ssid.isEmpty) return null;

    final password = fields['P'];
    final type = fields['T']?.trim();
    final isOpen = type == null || type.isEmpty || type.toLowerCase() == 'nopass';

    return (
      ssid: ssid,
      password: password == null || password.isEmpty ? null : password,
      security: isOpen ? null : type.toUpperCase(),
      hidden: fields['H']?.toLowerCase() == 'true',
    );
  }
}
