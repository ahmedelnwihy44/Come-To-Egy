import 'package:flutter/foundation.dart';

import '../core/models/load_state.dart';
import '../core/services/photo_picker.dart';
import '../features/smart_trip/data/models/memories.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

/// Memories (Figma 50:5396): My Discoveries and a folder per trip.
class MemoriesProvider extends ChangeNotifier {
  MemoriesProvider(this._repository);

  final TripsRepository _repository;

  LoadState _state = LoadState.initial;
  MemoriesOverview? _overview;
  bool _isNetworkError = false;
  bool _disposed = false;

  LoadState get state => _state;
  MemoriesOverview? get overview => _overview;
  bool get isNetworkError => _isNetworkError;

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    await _fetch();
  }

  /// Reloads without the skeleton (after coming back from a folder); keeps
  /// what is shown if it fails.
  Future<void> refresh() async {
    if (_overview == null) return load();
    try {
      _overview = await _repository.getMemories();
      _notify();
    } catch (_) {
      // Keep the current list.
    }
  }

  Future<void> _fetch() async {
    try {
      final overview = await _repository.getMemories();
      _overview = overview;
      _state = LoadState.loaded;
    } on TripsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// How adding memory photos went.
enum AddPhotosOutcome { added, cancelled, failed }

/// Result of [addMemoryPhotos]: [count] photos added to day [dayNumber].
class AddPhotosResult {
  const AddPhotosResult(this.outcome, {this.count = 0, this.memories});

  final AddPhotosOutcome outcome;
  final int count;

  /// The updated folder when photos were added.
  final TripMemories? memories;
}

/// Lets the user pick photos and uploads them to a visited place's
/// memories. Used by the trip folder and Active trip ("Add a memory photo").
Future<AddPhotosResult> addMemoryPhotos({
  required TripsRepository repository,
  required PhotoPicker picker,
  required String tripId,
  required String placeId,
}) async {
  final List<PickedPhoto> photos;
  try {
    photos = await picker.pickPhotos();
  } catch (_) {
    return const AddPhotosResult(AddPhotosOutcome.failed);
  }
  if (photos.isEmpty) return const AddPhotosResult(AddPhotosOutcome.cancelled);
  try {
    final memories = await repository.addMemoryPhotos(tripId, placeId, photos);
    return AddPhotosResult(
      AddPhotosOutcome.added,
      count: photos.length,
      memories: memories,
    );
  } catch (_) {
    return const AddPhotosResult(AddPhotosOutcome.failed);
  }
}

/// A trip folder (Figma 50:5510): visited places and their photos, by day.
class TripFolderProvider extends ChangeNotifier {
  TripFolderProvider(this._repository, this._picker, this.tripId);

  final TripsRepository _repository;
  final PhotoPicker _picker;
  final String tripId;

  LoadState _state = LoadState.initial;
  TripMemories? _memories;
  bool _isNetworkError = false;
  int? _day;
  String? _addingTo;
  bool _changed = false;
  bool _disposed = false;

  LoadState get state => _state;
  TripMemories? get memories => _memories;
  bool get isNetworkError => _isNetworkError;

  /// Day shown by the chips; null = All days.
  int? get selectedDay => _day;

  /// Stop id photos are being uploaded to, for its spinner.
  String? get addingTo => _addingTo;
  bool get isAdding => _addingTo != null;

  /// True once photos were added, so Memories can refresh.
  bool get changed => _changed;

  List<MemoryPlace> get places {
    final all = _memories?.places ?? const <MemoryPlace>[];
    final day = _day;
    return day == null ? all : all.where((p) => p.dayNumber == day).toList();
  }

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    try {
      final memories = await _repository.getTripMemories(tripId);
      _memories = memories;
      if (_day != null && !memories.dayNumbers.contains(_day)) _day = null;
      _state = memories.places.isEmpty ? LoadState.empty : LoadState.loaded;
    } on TripsException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    _notify();
  }

  void selectDay(int? day) {
    if (day == _day) return;
    _day = day;
    _notify();
  }

  /// Picks photos and adds them to [placeId].
  Future<AddPhotosResult> addPhotos(String placeId) async {
    if (isAdding) return const AddPhotosResult(AddPhotosOutcome.cancelled);
    _addingTo = placeId;
    _notify();
    final result = await addMemoryPhotos(
      repository: _repository,
      picker: _picker,
      tripId: tripId,
      placeId: placeId,
    );
    _addingTo = null;
    if (result.memories != null) {
      _memories = result.memories;
      _changed = true;
    }
    _notify();
    return result;
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
