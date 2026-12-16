import '../../../../core/services/landmark_recognizer.dart';
import '../../../../core/services/photo_picker.dart';
import '../../../../core/storage/local_database.dart';
import '../../../home/data/models/place_details_model.dart';
import '../../../home/data/models/place_model.dart';
import '../../../home/data/repositories/mock_places_data.dart';
import '../../../home/data/repositories/mock_places_repository.dart';
import '../../../home/data/repositories/places_repository.dart';
import '../models/scan_record.dart';
import 'mock_scan_data.dart';
import 'scan_repository.dart';

/// In-memory [ScanRepository]. The photo goes to [recognizer] (Gemini, or a
/// mock), and its answer is matched to [mockArtifacts] and the mock places.
class MockScanRepository implements ScanRepository {
  MockScanRepository({
    LandmarkRecognizer? recognizer,
    PlacesRepository? places,
    this.delay = const Duration(milliseconds: 300),
    this.failNextRequests = 0,
    this.minConfidence = 0.6,
    DateTime Function()? clock,
    JsonStore? store,
  }) : recognizer = recognizer ?? MockLandmarkRecognizer(),
       _places = places ?? MockPlacesRepository(delay: Duration.zero),
       _clock = clock ?? DateTime.now,
       _store = store;

  /// With a store (Hive), recent scans and their photos survive a restart.
  final JsonStore? _store;
  static const _scansKey = 'recent';
  static const _counterKey = 'counter';

  final LandmarkRecognizer recognizer;
  final PlacesRepository _places;
  final Duration delay;
  final DateTime Function() _clock;

  /// Below this the photo counts as "not recognized".
  final double minConfidence;

  /// Fails the next n non-recognition requests with a network error.
  int failNextRequests;

  static const Duration keepFor = Duration(days: 30);

  List<ScanRecord>? _scans;
  int _counter = 0;

  List<ScanRecord> get _all =>
      _scans ??= _restore() ?? mockRecentScans(_clock());

  /// Scans saved by an earlier launch, or null on the first one.
  List<ScanRecord>? _restore() {
    final saved = _store?.readList(_scansKey);
    if (saved == null) return null;
    _counter = (_store?.read(_counterKey) as num?)?.toInt() ?? 0;
    final scans = <ScanRecord>[];
    for (final s in saved) {
      try {
        scans.add(ScanRecord.fromJson(s as Map<String, dynamic>));
      } catch (_) {
        // Skip a scan that no longer reads after an app update.
      }
    }
    return scans;
  }

  /// Saves the scans kept for [keepFor]; older ones are dropped.
  Future<void> _persist() async {
    final store = _store;
    if (store == null) return;
    final since = _clock().subtract(keepFor);
    _all.removeWhere((s) => !s.scannedAt.isAfter(since));
    await store.write(_scansKey, [for (final s in _all) s.toJson()]);
    await store.write(_counterKey, _counter);
  }

  Future<void> _request() async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw const ScanException(ScanErrorKind.network);
    }
  }

  ScanRecord _copy(ScanRecord s) => ScanRecord.fromJson(s.toJson());

  /// Every name the recognizer may answer with.
  List<PlaceModel> get _catalog => [
    for (final a in mockArtifacts.values) a.place,
    ...MockPlacesData.places,
  ];

  static String normalize(String name) => name
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim()
      .replaceFirst(RegExp(r'^the '), '');

  /// The catalog entry for a recognizer answer, or null.
  PlaceModel? match(String name) {
    final key = normalize(name);
    if (key.isEmpty) return null;
    final catalog = _catalog;
    PlaceModel? byId(String id) {
      for (final p in catalog) {
        if (p.id == id) return p;
      }
      return null;
    }

    for (final p in catalog) {
      if (normalize(p.name) == key) return p;
    }
    final alias = mockScanAliases[key];
    if (alias != null) return byId(alias);
    for (final p in catalog) {
      final n = normalize(p.name);
      if (n.contains(key) || key.contains(n)) return p;
    }
    return null;
  }

  @override
  Future<ScanRecord?> identify(PickedPhoto photo) async {
    final Recognition answer;
    try {
      answer = await recognizer.recognize(
        photo.bytes,
        mimeType: photo.mimeType,
        candidates: [for (final p in _catalog) p.name],
      );
    } on RecognitionException catch (e) {
      throw ScanException(
        e.isNetwork ? ScanErrorKind.network : ScanErrorKind.server,
        e.message,
      );
    }
    final name = answer.name;
    if (!answer.recognized || name == null) return null;
    if (answer.confidence < minConfidence) return null;
    final place = match(name);
    if (place == null) return null;
    final artifact = mockArtifacts[place.id];
    // Load saved scans first, so the id counter continues from them.
    final all = _all;
    final scan = ScanRecord(
      id: 'scan_${++_counter}',
      placeId: place.id,
      name: place.name,
      locationLabel: place.area,
      city: place.city,
      // A real upload returns a URL; the mock keeps the bytes inline.
      photoUrl: Uri.dataFromBytes(
        photo.bytes,
        mimeType: photo.mimeType,
      ).toString(),
      matchPercent: (answer.confidence * 100).round().clamp(0, 100),
      scannedAt: _clock(),
      hostPlaceId: artifact?.hostPlaceId,
    );
    all.insert(0, scan);
    await _persist();
    return _copy(scan);
  }

  @override
  Future<PlaceDetailsModel> getDetails(String placeId) async {
    await _request();
    final artifact = mockArtifacts[placeId];
    if (artifact != null) {
      return PlaceDetailsModel.fromJson(artifact.details.toJson());
    }
    try {
      return await _places.getPlaceDetails(placeId);
    } on PlacesException catch (e) {
      throw ScanException(
        e.isNetwork ? ScanErrorKind.network : ScanErrorKind.server,
      );
    }
  }

  @override
  Future<List<ScanRecord>> recentScans() async {
    await _request();
    final since = _clock().subtract(keepFor);
    return [
      for (final s in _all)
        if (s.scannedAt.isAfter(since)) _copy(s),
    ]..sort((a, b) => b.scannedAt.compareTo(a.scannedAt));
  }

  @override
  Future<ScanRecord> getScan(String scanId) async {
    await _request();
    return _copy(_find(scanId));
  }

  ScanRecord _find(String scanId) => _all.firstWhere(
    (s) => s.id == scanId,
    orElse: () => throw const ScanException(ScanErrorKind.server),
  );

  @override
  Future<ScanRecord> setSaved(
    String scanId,
    ScanSaveStatus status, {
    String? tripId,
    String? tripName,
    int? dayNumber,
  }) async {
    await _request();
    final i = _all.indexOf(_find(scanId));
    _all[i] = _all[i].copyWith(
      status: status,
      tripId: tripId,
      tripName: tripName,
      dayNumber: dayNumber,
    );
    await _persist();
    return _copy(_all[i]);
  }

  @override
  Future<void> clearRecent() async {
    await _request();
    _all.clear();
    await _persist();
  }
}
