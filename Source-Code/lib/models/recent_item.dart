import 'dart:convert';

enum RecentItemType { scheme, service }

class RecentItem {
  const RecentItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.viewedAtMillis,
  });

  final String id;
  final RecentItemType type;
  final String title;
  final String subtitle;
  final int viewedAtMillis;

  String toJsonString() {
    return jsonEncode({
      'id': id,
      'type': type.name,
      'title': title,
      'subtitle': subtitle,
      'viewedAtMillis': viewedAtMillis,
    });
  }

  static RecentItem? fromJsonString(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;
      final id = decoded['id'];
      final typeName = decoded['type'];
      final title = decoded['title'];
      final subtitle = decoded['subtitle'];
      final viewedAt = decoded['viewedAtMillis'];
      if (id is! String || title is! String || subtitle is! String || viewedAt is! int) {
        return null;
      }
      return RecentItem(
        id: id,
        type: typeName == RecentItemType.service.name
            ? RecentItemType.service
            : RecentItemType.scheme,
        title: title,
        subtitle: subtitle,
        viewedAtMillis: viewedAt,
      );
    } catch (_) {
      return null;
    }
  }
}
