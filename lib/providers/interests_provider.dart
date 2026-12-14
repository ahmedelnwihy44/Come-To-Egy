import 'package:flutter/foundation.dart';

import '../features/interests/data/models/interest_model.dart';
import '../features/interests/data/repositories/interests_repository.dart';

enum InterestsLoadState { initial, loading, loaded, empty, error }

/// Pick interests state. The selection is made before sign-in (Figma order:
/// onboarding → interests → auth) and saved with [saveForUser] once the user
/// has an account.
class InterestsProvider extends ChangeNotifier {
  InterestsProvider(this._repository);

  final InterestsRepository _repository;

  static const int minSelection = 3;

  InterestsLoadState _state = InterestsLoadState.initial;
  List<InterestModel> _interests = const [];
  final Set<String> _selectedIds = {};
  bool _isNetworkError = false;
  bool _isSaving = false;

  InterestsLoadState get state => _state;
  List<InterestModel> get interests => _interests;
  Set<String> get selectedIds => Set.unmodifiable(_selectedIds);
  int get selectedCount => _selectedIds.length;
  bool get canContinue => _selectedIds.length >= minSelection;
  bool get isNetworkError => _isNetworkError;
  bool get isSaving => _isSaving;

  bool isSelected(String id) => _selectedIds.contains(id);

  Future<void> loadInterests() async {
    _state = InterestsLoadState.loading;
    notifyListeners();
    try {
      _interests = await _repository.getInterests();
      _state = _interests.isEmpty
          ? InterestsLoadState.empty
          : InterestsLoadState.loaded;
    } on InterestsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = InterestsLoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = InterestsLoadState.error;
    }
    notifyListeners();
  }

  /// Loads once; later calls are ignored unless the last load failed.
  Future<void> ensureLoaded() async {
    if (_state == InterestsLoadState.initial ||
        _state == InterestsLoadState.error) {
      await loadInterests();
    }
  }

  void toggle(String id) {
    if (!_selectedIds.remove(id)) _selectedIds.add(id);
    notifyListeners();
  }

  /// Sends the selection to the backend for [userId]. Returns false on
  /// failure; the selection is kept so it can be retried later.
  Future<bool> saveForUser(String userId) async {
    if (_selectedIds.isEmpty) return true;
    _isSaving = true;
    notifyListeners();
    try {
      await _repository.saveUserInterests(
        userId: userId,
        interestIds: _selectedIds.toList(),
      );
      return true;
    } catch (_) {
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}
