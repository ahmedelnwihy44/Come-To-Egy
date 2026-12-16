import 'dart:convert';

import 'package:hive_ce_flutter/hive_flutter.dart';

/// Large data kept on the device with Hive: trips and their tracker,
/// trip memories and recent scans (photos included).
///
/// Every value is stored as a JSON string made with the models' own
/// `toJson`, so no Hive type adapters or code generation are needed and a
/// model change only needs its `fromJson` to stay compatible.
class LocalDatabase {
  LocalDatabase._(this.trips, this.scans);

  /// Smart Trip: plans, saved trips, tracker state and memory photos.
  final JsonStore trips;

  /// Scan: recent scans (kept 30 days).
  final JsonStore scans;

  static const _tripsBox = 'trips';
  static const _scansBox = 'scans';

  /// Opens the boxes. Call once before `runApp`. [path] is for tests;
  /// the app uses the platform's documents folder (IndexedDB on the web).
  static Future<LocalDatabase> open({String? path}) async {
    if (path == null) {
      await Hive.initFlutter();
    } else {
      Hive.init(path);
    }
    return LocalDatabase._(
      JsonStore(await Hive.openBox<String>(_tripsBox)),
      JsonStore(await Hive.openBox<String>(_scansBox)),
    );
  }

  /// Forgets the user's data (Log out, Delete account).
  Future<void> clear() async {
    await trips.clear();
    await scans.clear();
  }

  Future<void> close() => Hive.close();
}

/// One Hive box of JSON values by key.
class JsonStore {
  JsonStore(this._box);

  final Box<String> _box;

  /// The decoded value at [key], or null if missing or unreadable.
  Object? read(String key) {
    final raw = _box.get(key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw);
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic>? readMap(String key) {
    final value = read(key);
    return value is Map<String, dynamic> ? value : null;
  }

  List<dynamic>? readList(String key) {
    final value = read(key);
    return value is List ? value : null;
  }

  /// Saves [value] (maps, lists, strings, numbers, bools) as JSON.
  Future<void> write(String key, Object? value) =>
      _box.put(key, jsonEncode(value));

  Future<void> delete(String key) => _box.delete(key);

  Future<void> clear() => _box.clear();
}
