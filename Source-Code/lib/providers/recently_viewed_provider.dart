import 'package:flutter/foundation.dart';

import '../core/constants/app_constants.dart';
import '../models/recent_item.dart';
import '../models/scheme_model.dart';
import '../models/service_procedure_model.dart';
import '../services/local_storage_service.dart';

class RecentlyViewedProvider extends ChangeNotifier {
  RecentlyViewedProvider({LocalStorageService? storage})
      : _storage = storage,
        _items = _loadItems(storage);

  static const int _maxItems = 8;

  final LocalStorageService? _storage;
  final List<RecentItem> _items;

  List<RecentItem> get items => List.unmodifiable(_items);

  static List<RecentItem> _loadItems(LocalStorageService? storage) {
    if (storage == null) return <RecentItem>[];
    return storage
        .loadStringList(AppConstants.recentlyViewedKey)
        .map(RecentItem.fromJsonString)
        .whereType<RecentItem>()
        .toList();
  }

  Future<void> recordScheme(GovernmentScheme scheme) {
    return _record(
      RecentItem(
        id: scheme.id,
        type: RecentItemType.scheme,
        title: scheme.title,
        subtitle: scheme.department,
        viewedAtMillis: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  Future<void> recordService(ServiceProcedure service) {
    return _record(
      RecentItem(
        id: service.id,
        type: RecentItemType.service,
        title: service.title,
        subtitle: service.agency,
        viewedAtMillis: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  Future<void> _record(RecentItem item) async {
    _items.removeWhere((existing) => existing.id == item.id && existing.type == item.type);
    _items.insert(0, item);
    if (_items.length > _maxItems) {
      _items.removeRange(_maxItems, _items.length);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> clear() async {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    await _storage?.saveStringList(
      AppConstants.recentlyViewedKey,
      _items.map((item) => item.toJsonString()).toList(),
    );
  }
}
