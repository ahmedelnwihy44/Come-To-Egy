import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

/// A photo the user picked, ready to upload.
class PickedPhoto {
  const PickedPhoto({required this.bytes, required this.name});

  final Uint8List bytes;
  final String name;

  /// MIME type from the file name; JPEG when unknown.
  String get mimeType {
    final lower = name.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.gif')) return 'image/gif';
    return 'image/jpeg';
  }
}

/// Picks photos from the gallery (trip memories). Behind an interface so
/// tests and previews can supply their own photos.
abstract class PhotoPicker {
  /// The picked photos; empty when the user cancels.
  Future<List<PickedPhoto>> pickPhotos();

  /// One photo (Scan → Gallery); null when the user cancels.
  Future<PickedPhoto?> pickPhoto();
}

/// [PhotoPicker] backed by the image_picker package (Android photo picker,
/// no storage permission needed). Photos are scaled down before upload.
class GalleryPhotoPicker implements PhotoPicker {
  GalleryPhotoPicker([ImagePicker? picker]) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  static const double _maxSide = 2048;
  static const int _quality = 85;

  @override
  Future<List<PickedPhoto>> pickPhotos() async {
    final files = await _picker.pickMultiImage(
      maxWidth: _maxSide,
      maxHeight: _maxSide,
      imageQuality: _quality,
    );
    return [
      for (final file in files)
        PickedPhoto(bytes: await file.readAsBytes(), name: file.name),
    ];
  }

  @override
  Future<PickedPhoto?> pickPhoto() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: _maxSide,
      maxHeight: _maxSide,
      imageQuality: _quality,
    );
    if (file == null) return null;
    return PickedPhoto(bytes: await file.readAsBytes(), name: file.name);
  }
}
