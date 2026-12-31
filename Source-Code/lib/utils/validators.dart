abstract final class Validators {
  static String normalizeQuery(String raw) => raw.trim().toLowerCase();

  static bool isValidHttpsUrl(String value) {
    final uri = Uri.tryParse(value.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  }
}
