import '../../../../core/services/photo_picker.dart';
import '../../../home/data/models/place_details_model.dart';
import '../models/scan_record.dart';

enum ScanErrorKind { network, server }

class ScanException implements Exception {
  const ScanException(this.kind, [this.message]);

  final ScanErrorKind kind;
  final String? message;

  bool get isNetwork => kind == ScanErrorKind.network;

  @override
  String toString() => 'ScanException($kind, $message)';
}

/// Scan (section 11): recognition, the result page data and Recent scans.
abstract class ScanRepository {
  /// Sends [photo] to the recognizer (Gemini) and matches the answer to our
  /// database. Returns the new scan, or null when nothing matched with
  /// enough confidence ("We couldn't recognize this").
  Future<ScanRecord?> identify(PickedPhoto photo);

  /// The full page for a recognized landmark or artifact.
  Future<PlaceDetailsModel> getDetails(String placeId);

  /// Scans of the last 30 days, newest first.
  Future<List<ScanRecord>> recentScans();

  Future<ScanRecord> getScan(String scanId);

  /// Records where the photo was saved.
  Future<ScanRecord> setSaved(
    String scanId,
    ScanSaveStatus status, {
    String? tripId,
    String? tripName,
    int? dayNumber,
  });

  /// Removes every scan from Recent scans (saved photos stay saved).
  Future<void> clearRecent();
}
