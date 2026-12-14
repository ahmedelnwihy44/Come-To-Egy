import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';

import 'photo_picker.dart';

enum CameraFailure { unavailable, denied }

class CameraOpenException implements Exception {
  const CameraOpenException(this.failure);

  final CameraFailure failure;

  @override
  String toString() => 'CameraOpenException($failure)';
}

/// A live camera for Scan (66:5496).
abstract class ScanCamera {
  /// Full-bleed live preview (cropped to fill).
  Widget buildPreview();

  bool get hasFlash;

  Future<void> setFlash(bool on);

  Future<PickedPhoto> capture();

  Future<void> dispose();
}

/// Opens the back camera. Behind an interface so tests and the web
/// preview can run without one.
abstract class CameraSource {
  /// Throws [CameraOpenException] when there is no camera or no permission.
  Future<ScanCamera> open();
}

/// [CameraSource] backed by the camera package.
class DeviceCameraSource implements CameraSource {
  @override
  Future<ScanCamera> open() async {
    final List<CameraDescription> cameras;
    try {
      cameras = await availableCameras();
    } on CameraException {
      throw const CameraOpenException(CameraFailure.unavailable);
    }
    if (cameras.isEmpty) {
      throw const CameraOpenException(CameraFailure.unavailable);
    }
    final back = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );
    final controller = CameraController(
      back,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );
    try {
      await controller.initialize();
    } on CameraException catch (e) {
      await _disposeQuietly(controller);
      throw CameraOpenException(
        e.code.contains('AccessDenied') || e.code.contains('Restricted')
            ? CameraFailure.denied
            : CameraFailure.unavailable,
      );
    } catch (_) {
      await _disposeQuietly(controller);
      throw const CameraOpenException(CameraFailure.unavailable);
    }
    try {
      await controller.setFlashMode(FlashMode.off);
    } on CameraException {
      // Some cameras have no flash.
    }
    return _DeviceCamera(
      controller,
      hasFlash: back.lensDirection == CameraLensDirection.back,
    );
  }
}

Future<void> _disposeQuietly(CameraController controller) async {
  try {
    await controller.dispose();
  } catch (_) {
    // CameraX throws when the preview surface was never created.
  }
}

class _DeviceCamera implements ScanCamera {
  _DeviceCamera(this._controller, {required this.hasFlash});

  final CameraController _controller;

  @override
  final bool hasFlash;

  @override
  Widget buildPreview() {
    final size = _controller.value.previewSize;
    // previewSize is in sensor (landscape) orientation.
    return ClipRect(
      child: SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: size?.height ?? 1,
            height: size?.width ?? 1,
            child: CameraPreview(_controller),
          ),
        ),
      ),
    );
  }

  @override
  Future<void> setFlash(bool on) async {
    try {
      await _controller.setFlashMode(on ? FlashMode.torch : FlashMode.off);
    } on CameraException {
      // No flash on this camera.
    }
  }

  @override
  Future<PickedPhoto> capture() async {
    final file = await _controller.takePicture();
    return PickedPhoto(bytes: await file.readAsBytes(), name: file.name);
  }

  @override
  Future<void> dispose() => _disposeQuietly(_controller);
}
