import 'dart:convert';

import 'package:come_to_egy/core/services/photo_picker.dart';

/// A 1×1 PNG, so picked photos decode in widget tests.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChw'
  'GA60e6kgAAAABJRU5ErkJggg==',
);

/// [PhotoPicker] that returns [count] photos (0 = the user cancelled).
class FakePhotoPicker implements PhotoPicker {
  FakePhotoPicker({this.count = 1});

  int count;
  int calls = 0;

  @override
  Future<List<PickedPhoto>> pickPhotos() async {
    calls++;
    return [
      for (var i = 0; i < count; i++)
        PickedPhoto(bytes: _png, name: 'photo_$i.png'),
    ];
  }
}
