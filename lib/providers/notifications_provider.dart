import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../features/home/data/models/notification_model.dart';
import '../features/home/data/repositories/places_repository.dart';

/// Notifications (110:12215): grouped Today / Earlier, unread highlighted.
class NotificationsProvider extends ChangeNotifier {
  NotificationsProvider(this._repository, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final PlacesRepository _repository;
  final DateTime Function() _clock;

  LoadState _state = LoadState.initial;
  List<NotificationModel> _items = const [];
  bool _isNetworkError = false;

  LoadState get state => _state;
  bool get isNetworkError => _isNetworkError;
  DateTime get now => _clock();

  List<NotificationModel> get today => _items.where(_isToday).toList();
  List<NotificationModel> get earlier =>
      _items.where((n) => !_isToday(n)).toList();
  int get unreadCount => _items.where((n) => !n.isRead).length;

  bool _isToday(NotificationModel n) {
    final now = _clock();
    return n.createdAt.year == now.year &&
        n.createdAt.month == now.month &&
        n.createdAt.day == now.day;
  }

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      final items = await _repository.getNotifications();
      _items = [...items]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      _state = _items.isEmpty ? LoadState.empty : LoadState.loaded;
    } on PlacesException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> ensureLoaded() async {
    if (_state == LoadState.initial || _state == LoadState.error) await load();
  }

  /// Marks one item read right away; reverts if the request fails.
  Future<bool> markRead(String id) async {
    final before = _items;
    if (!before.any((n) => n.id == id && !n.isRead)) return true;
    _items = [
      for (final n in before) n.id == id ? n.copyWith(isRead: true) : n,
    ];
    notifyListeners();
    try {
      await _repository.markNotificationRead(id);
      return true;
    } catch (_) {
      _items = before;
      notifyListeners();
      return false;
    }
  }

  /// "Mark all as read"; reverts if the request fails.
  Future<bool> markAllRead() async {
    final before = _items;
    if (unreadCount == 0) return true;
    _items = [for (final n in before) n.copyWith(isRead: true)];
    notifyListeners();
    try {
      await _repository.markAllNotificationsRead();
      return true;
    } catch (_) {
      _items = before;
      notifyListeners();
      return false;
    }
  }
}
