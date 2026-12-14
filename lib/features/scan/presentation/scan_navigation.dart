import 'package:flutter/material.dart';

import '../../../core/routes/routes_manager.dart';
import '../../../core/services/photo_picker.dart';
import '../data/models/scan_record.dart';

/// Arguments for [RoutesManager.scanResult]. [photo] is the picture just
/// taken; scans opened from Recent scans load theirs from the record.
class ScanResultArgs {
  const ScanResultArgs(this.scan, {this.photo});

  final ScanRecord scan;
  final PickedPhoto? photo;
}

/// Scan screens hide the bottom nav (CLAUDE.md §5): root navigator.
/// Completes with the scan as last saved, if it changed.
Future<ScanRecord?> openScanResult(
  BuildContext context,
  ScanRecord scan, {
  PickedPhoto? photo,
}) async {
  final result = await Navigator.of(context, rootNavigator: true).pushNamed(
    RoutesManager.scanResult,
    arguments: ScanResultArgs(scan, photo: photo),
  );
  return result is ScanRecord ? result : null;
}

Future<void> openRecentScans(BuildContext context) => Navigator.of(
  context,
  rootNavigator: true,
).pushNamed(RoutesManager.recentScans);
