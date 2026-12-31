import 'package:flutter/foundation.dart';

import '../core/constants/app_constants.dart';
import '../services/local_storage_service.dart';

class BookmarkProvider extends ChangeNotifier {
  BookmarkProvider({LocalStorageService? storage})
      : _storage = storage,
        _schemeIds = storage?.loadStringSet(AppConstants.bookmarkedSchemeIdsKey) ?? <String>{},
        _serviceIds = storage?.loadStringSet(AppConstants.bookmarkedServiceIdsKey) ?? <String>{},
        _completedStepKeys = storage?.loadStringSet(AppConstants.completedStepKeysKey) ?? <String>{};

  final LocalStorageService? _storage;
  final Set<String> _schemeIds;
  final Set<String> _serviceIds;
  final Set<String> _completedStepKeys;

  Set<String> get bookmarkedSchemeIds => Set.unmodifiable(_schemeIds);
  Set<String> get bookmarkedServiceIds => Set.unmodifiable(_serviceIds);

  int get totalSavedCount => _schemeIds.length + _serviceIds.length;

  bool isSchemeSaved(String id) => _schemeIds.contains(id);
  bool isServiceSaved(String id) => _serviceIds.contains(id);

  bool isStepCompleted(String parentId, int stepIndex) {
    return _completedStepKeys.contains('$parentId:$stepIndex');
  }

  int completedStepCount(String parentId, int totalSteps) {
    var count = 0;
    for (var i = 0; i < totalSteps; i++) {
      if (isStepCompleted(parentId, i)) count++;
    }
    return count;
  }

  Future<void> toggleScheme(String id) async {
    if (!_schemeIds.add(id)) {
      _schemeIds.remove(id);
    }
    notifyListeners();
    await _storage?.saveStringSet(AppConstants.bookmarkedSchemeIdsKey, _schemeIds);
  }

  Future<void> toggleService(String id) async {
    if (!_serviceIds.add(id)) {
      _serviceIds.remove(id);
    }
    notifyListeners();
    await _storage?.saveStringSet(AppConstants.bookmarkedServiceIdsKey, _serviceIds);
  }

  Future<void> toggleStep(String parentId, int stepIndex) async {
    final key = '$parentId:$stepIndex';
    if (!_completedStepKeys.add(key)) {
      _completedStepKeys.remove(key);
    }
    notifyListeners();
    await _storage?.saveStringSet(AppConstants.completedStepKeysKey, _completedStepKeys);
  }

  Future<void> clearStepsFor(String parentId) async {
    final prefix = '$parentId:';
    final before = _completedStepKeys.length;
    _completedStepKeys.removeWhere((key) => key.startsWith(prefix));
    if (_completedStepKeys.length == before) return;
    notifyListeners();
    await _storage?.saveStringSet(AppConstants.completedStepKeysKey, _completedStepKeys);
  }
}
