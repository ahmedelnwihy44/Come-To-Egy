import 'package:flutter/foundation.dart';

import '../features/home/data/repositories/places_repository.dart';

/// Heart / save toggles on place and category cards, shared app-wide so a
/// place saved on one screen shows as saved everywhere.
class SavedPlacesProvider extends ChangeNotifier {
  SavedPlacesProvider(this._repository);

  final PlacesRepository _repository;

  final Set<String> _ids = {};
  bool _loaded = false;

  bool isSaved(String id) => _ids.contains(id);

  /// Every saved place and hotel id (Profile › Saved).
  Set<String> get ids => Set.unmodifiable(_ids);
  bool get isLoaded => _loaded;

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    try {
      final ids = await _repository.getSavedIds();
      _ids
        ..clear()
        ..addAll(ids);
      _loaded = true;
      notifyListeners();
    } catch (_) {
      // Hearts just show as unsaved; the next call retries.
    }
  }

  /// Flips the heart right away; reverts and returns false if saving fails.
  Future<bool> toggle(String id) async {
    final saved = !_ids.contains(id);
    saved ? _ids.add(id) : _ids.remove(id);
    notifyListeners();
    try {
      await _repository.setSaved(id, saved: saved);
      return true;
    } catch (_) {
      saved ? _ids.remove(id) : _ids.add(id);
      notifyListeners();
      return false;
    }
  }
}
