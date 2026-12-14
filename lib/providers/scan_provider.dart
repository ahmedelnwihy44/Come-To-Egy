import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../core/models/load_state.dart';
import '../core/services/camera_source.dart';
import '../core/services/photo_picker.dart';
import '../features/home/data/models/place_details_model.dart';
import '../features/scan/data/models/scan_record.dart';
import '../features/scan/data/repositories/scan_repository.dart';
import '../features/smart_trip/data/models/active_trip.dart';
import '../features/smart_trip/data/models/trip_model.dart';
import '../features/smart_trip/data/repositories/trips_repository.dart';

enum CameraState { opening, ready, unavailable, denied }

/// Camera (66:5496) → Identifying (66:5552) → Not recognized (66:5604).
enum ScanPhase { live, identifying, notRecognized }

/// Why identifying stopped without a result (snackbar).
enum ScanFailure { network, server }

/// The Scan camera screen.
class ScanProvider extends ChangeNotifier {
  ScanProvider(this._repository, this._cameras, this._picker);

  final ScanRepository _repository;
  final CameraSource _cameras;
  final PhotoPicker _picker;

  CameraState _cameraState = CameraState.opening;
  ScanCamera? _camera;
  bool _flashOn = false;
  ScanPhase _phase = ScanPhase.live;
  PickedPhoto? _photo;
  String? _lastPhotoUrl;
  bool _disposed = false;
  int _request = 0;

  /// The open in progress, so a second call joins it.
  Future<void>? _opening;

  /// False after closeCamera: an open that finishes then is released.
  bool _wantCamera = false;

  CameraState get cameraState => _cameraState;
  ScanCamera? get camera => _camera;
  bool get flashOn => _flashOn;
  ScanPhase get phase => _phase;

  /// The frozen photo while identifying / not recognized.
  Uint8List? get photo => _photo?.bytes;

  /// Thumbnail on the Gallery button: the latest scan.
  String? get lastPhotoUrl => _lastPhotoUrl;

  bool get canShoot =>
      _phase == ScanPhase.live && _cameraState == CameraState.ready;

  Future<void> load() async {
    await Future.wait([openCamera(), _loadThumbnail()]);
  }

  Future<void> _loadThumbnail() async {
    try {
      final scans = await _repository.recentScans();
      _lastPhotoUrl = scans.isEmpty ? null : scans.first.photoUrl;
      _notify();
    } catch (_) {
      // The Gallery button falls back to an icon.
    }
  }

  /// Opens the camera once. Calls while it is opening wait for the same
  /// open (the permission dialog pauses the app in the middle of it).
  Future<void> openCamera() {
    _wantCamera = true;
    if (_camera != null || _disposed) return Future.value();
    return _opening ??= _open().whenComplete(() => _opening = null);
  }

  Future<void> _open() async {
    _cameraState = CameraState.opening;
    _notify();
    try {
      final camera = await _cameras.open();
      if (!_wantCamera || _disposed) {
        await _release(camera);
        return;
      }
      _camera = camera;
      _cameraState = CameraState.ready;
    } on CameraOpenException catch (e) {
      _cameraState = e.failure == CameraFailure.denied
          ? CameraState.denied
          : CameraState.unavailable;
    } catch (e) {
      // e.g. MissingPluginException when the app was hot-restarted after
      // adding the camera plugin instead of rebuilt.
      debugPrint('[Scan] camera failed to open: $e');
      _cameraState = CameraState.unavailable;
    }
    _notify();
  }

  /// Releases the camera (app in background, result page on top). An open
  /// still in progress is released when it finishes.
  Future<void> closeCamera() async {
    _wantCamera = false;
    final camera = _camera;
    _camera = null;
    _flashOn = false;
    if (camera != null) await _release(camera);
  }

  /// Disposing can throw (CameraX: before the preview was ever shown);
  /// the camera is gone either way.
  static Future<void> _release(ScanCamera camera) async {
    try {
      await camera.dispose();
    } catch (e) {
      debugPrint('[Scan] camera dispose failed: $e');
    }
  }

  Future<void> toggleFlash() async {
    final camera = _camera;
    if (camera == null || !camera.hasFlash) return;
    _flashOn = !_flashOn;
    _notify();
    await camera.setFlash(_flashOn);
  }

  /// Shutter: takes a photo and identifies it.
  Future<ScanOutcome> capture() async {
    final camera = _camera;
    if (!canShoot || camera == null) return const ScanOutcome.none();
    final PickedPhoto photo;
    try {
      photo = await camera.capture();
    } catch (_) {
      return const ScanOutcome.failed(ScanFailure.server);
    }
    return identify(photo);
  }

  /// Gallery: picks a photo and identifies it.
  Future<ScanOutcome> pickFromGallery() async {
    if (_phase == ScanPhase.identifying) return const ScanOutcome.none();
    final photo = await _picker.pickPhoto();
    if (photo == null) return const ScanOutcome.none();
    return identify(photo);
  }

  Future<ScanOutcome> identify(PickedPhoto photo) async {
    final request = ++_request;
    _photo = photo;
    _phase = ScanPhase.identifying;
    _notify();
    try {
      final scan = await _repository.identify(photo);
      if (request != _request) return const ScanOutcome.none();
      if (scan == null) {
        _phase = ScanPhase.notRecognized;
        _notify();
        return const ScanOutcome.none();
      }
      _lastPhotoUrl = scan.photoUrl;
      return ScanOutcome.recognized(scan, photo);
    } on ScanException catch (e) {
      if (request != _request) return const ScanOutcome.none();
      reset();
      return ScanOutcome.failed(
        e.isNetwork ? ScanFailure.network : ScanFailure.server,
      );
    } catch (_) {
      if (request != _request) return const ScanOutcome.none();
      reset();
      return const ScanOutcome.failed(ScanFailure.server);
    }
  }

  /// Cancel while identifying, Try again, or back from the result.
  void reset() {
    _request++;
    _phase = ScanPhase.live;
    _photo = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _wantCamera = false;
    final camera = _camera;
    _camera = null;
    if (camera != null) _release(camera);
    super.dispose();
  }
}

/// What a capture led to.
class ScanOutcome {
  const ScanOutcome.none() : scan = null, photo = null, failure = null;
  const ScanOutcome.recognized(ScanRecord this.scan, PickedPhoto this.photo)
    : failure = null;
  const ScanOutcome.failed(ScanFailure this.failure)
    : scan = null,
      photo = null;

  final ScanRecord? scan;
  final PickedPhoto? photo;
  final ScanFailure? failure;
}

/// The trip a scanned place belongs to ("In your active trip").
class ScanTripMatch {
  const ScanTripMatch({
    required this.tripId,
    required this.tripName,
    required this.status,
    required this.stopId,
    required this.stopName,
    required this.dayNumber,
    required this.date,
  });

  final String tripId;
  final String tripName;
  final TripStatus status;

  /// The trip stop the photo goes to (the place, or the museum that
  /// shows the artifact).
  final String stopId;
  final String stopName;
  final int dayNumber;
  final DateTime date;
}

enum SaveResult { saved, failedNetwork, failed }

/// Scan result (67:5495, 68:5644): the place page, its trip and saving.
class ScanResultProvider extends ChangeNotifier {
  ScanResultProvider(
    this._scans,
    this._trips, {
    required ScanRecord scan,
    PickedPhoto? photo,
  }) : _scan = scan,
       _photo = photo;

  final ScanRepository _scans;
  final TripsRepository _trips;
  PickedPhoto? _photo;

  ScanRecord _scan;
  LoadState _state = LoadState.initial;
  PlaceDetailsModel? _details;
  ScanTripMatch? _trip;
  bool _isNetworkError = false;
  bool _overviewExpanded = false;
  bool _saving = false;
  bool _disposed = false;

  ScanRecord get scan => _scan;
  LoadState get state => _state;
  PlaceDetailsModel? get details => _details;
  ScanTripMatch? get trip => _trip;
  bool get isNetworkError => _isNetworkError;
  bool get overviewExpanded => _overviewExpanded;
  bool get saving => _saving;

  bool get savedToTrip => _scan.status == ScanSaveStatus.savedToTrip;
  bool get savedToDiscoveries => _scan.status == ScanSaveStatus.discoveries;

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    try {
      final results = await Future.wait([
        _scans.getDetails(_scan.placeId),
        _findTrip(),
      ]);
      _details = results[0] as PlaceDetailsModel;
      _trip = results[1] as ScanTripMatch?;
      _state = LoadState.loaded;
    } on ScanException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    _notify();
  }

  /// The first trip (active, then upcoming, then completed) that visits
  /// the place or the museum showing it. Trip errors just hide the card.
  Future<ScanTripMatch?> _findTrip() async {
    try {
      final trips = await _trips.getTrips();
      const order = [
        TripStatus.active,
        TripStatus.upcoming,
        TripStatus.completed,
      ];
      final sorted = [...trips]
        ..sort(
          (a, b) => order.indexOf(a.status).compareTo(order.indexOf(b.status)),
        );
      final ids = _scan.tripPlaceIds;
      for (final t in sorted) {
        final ActiveTrip trip;
        try {
          trip = await _trips.getActiveTrip(t.id);
        } catch (_) {
          continue;
        }
        for (final day in trip.days) {
          for (final place in day.places) {
            if (ids.contains(place.placeId)) {
              return ScanTripMatch(
                tripId: t.id,
                tripName: t.name,
                status: t.status,
                stopId: place.id,
                stopName: place.name,
                dayNumber: day.dayNumber,
                date: day.date,
              );
            }
          }
        }
      }
    } catch (_) {}
    return null;
  }

  void toggleOverview() {
    _overviewExpanded = !_overviewExpanded;
    _notify();
  }

  Future<PickedPhoto> _photoToUpload() async {
    final photo = _photo;
    if (photo != null) return photo;
    final url = _scan.photoUrl;
    if (url.startsWith('data:')) {
      final data = UriData.parse(url);
      return PickedPhoto(
        bytes: data.contentAsBytes(),
        name: 'scan.${data.mimeType.split('/').last}',
      );
    }
    // Sample scans keep their photo in the app's assets.
    final bytes = await rootBundle.load(url);
    return _photo = PickedPhoto(
      bytes: bytes.buffer.asUint8List(),
      name: url.split('/').last,
    );
  }

  /// "Add to trip memories" → the trip folder of [trip].
  Future<SaveResult> saveToTrip() async {
    final trip = _trip;
    if (trip == null || _saving) return SaveResult.failed;
    return _save(() async {
      await _trips.addMemoryPhotos(trip.tripId, trip.stopId, [
        await _photoToUpload(),
      ], fromScan: true);
      return _scans.setSaved(
        _scan.id,
        ScanSaveStatus.savedToTrip,
        tripId: trip.tripId,
        tripName: trip.tripName,
        dayNumber: trip.dayNumber,
      );
    });
  }

  /// "Save to My Discoveries".
  Future<SaveResult> saveToDiscoveries() {
    if (_saving) return Future.value(SaveResult.failed);
    return _save(() => _scans.setSaved(_scan.id, ScanSaveStatus.discoveries));
  }

  Future<SaveResult> _save(Future<ScanRecord> Function() run) async {
    _saving = true;
    _notify();
    try {
      _scan = await run();
      return SaveResult.saved;
    } on ScanException catch (e) {
      return e.isNetwork ? SaveResult.failedNetwork : SaveResult.failed;
    } on TripsException catch (e) {
      return e.isNetwork ? SaveResult.failedNetwork : SaveResult.failed;
    } catch (_) {
      return SaveResult.failed;
    } finally {
      _saving = false;
      _notify();
    }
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

enum ScanFilter { all, savedToTrips, discoveries, notSaved }

enum ScanGroup { today, yesterday, earlier }

/// Recent scans (76:6167).
class RecentScansProvider extends ChangeNotifier {
  RecentScansProvider(this._repository, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final ScanRepository _repository;
  final DateTime Function() _clock;

  LoadState _state = LoadState.initial;
  List<ScanRecord> _scans = const [];
  ScanFilter _filter = ScanFilter.all;
  bool _isNetworkError = false;
  bool _disposed = false;

  LoadState get state => _state;
  ScanFilter get filter => _filter;
  bool get isNetworkError => _isNetworkError;
  DateTime get now => _clock();

  /// Every scan, before filtering.
  List<ScanRecord> get all => _scans;

  List<ScanRecord> get visible => [
    for (final s in _scans)
      if (switch (_filter) {
        ScanFilter.all => true,
        ScanFilter.savedToTrips => s.status == ScanSaveStatus.savedToTrip,
        ScanFilter.discoveries => s.status == ScanSaveStatus.discoveries,
        ScanFilter.notSaved => s.status == ScanSaveStatus.notSaved,
      })
        s,
  ];

  /// Today / Yesterday / Earlier, newest first.
  List<(ScanGroup, List<ScanRecord>)> get groups {
    final now = _clock();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final byGroup = <ScanGroup, List<ScanRecord>>{};
    for (final s in visible) {
      final group = !s.scannedAt.isBefore(today)
          ? ScanGroup.today
          : !s.scannedAt.isBefore(yesterday)
          ? ScanGroup.yesterday
          : ScanGroup.earlier;
      (byGroup[group] ??= []).add(s);
    }
    return [
      for (final g in ScanGroup.values)
        if (byGroup[g] != null) (g, byGroup[g]!),
    ];
  }

  Future<void> load() async {
    _state = LoadState.loading;
    _notify();
    try {
      _scans = await _repository.recentScans();
      _state = _scans.isEmpty ? LoadState.empty : LoadState.loaded;
    } on ScanException catch (e) {
      _isNetworkError = e.isNetwork;
      _state = LoadState.error;
    } catch (_) {
      _isNetworkError = false;
      _state = LoadState.error;
    }
    _notify();
  }

  void setFilter(ScanFilter filter) {
    _filter = filter;
    _notify();
  }

  /// Refreshes one scan after its result page saved it.
  void replace(ScanRecord scan) {
    _scans = [for (final s in _scans) s.id == scan.id ? scan : s];
    _notify();
  }

  /// Trash button: clears the list. Returns false when it failed.
  Future<bool> clearAll() async {
    try {
      await _repository.clearRecent();
    } catch (_) {
      return false;
    }
    _scans = const [];
    _state = LoadState.empty;
    _notify();
    return true;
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
