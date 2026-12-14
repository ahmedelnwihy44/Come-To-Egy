import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// What the recognizer saw in a photo (CLAUDE.md §8).
class Recognition {
  const Recognition({required this.recognized, this.name, this.confidence = 0});

  const Recognition.none() : this(recognized: false);

  /// False when the photo shows no Egyptian landmark, statue or artifact.
  final bool recognized;

  /// The landmark's English name, ideally one of the names we sent.
  final String? name;

  /// 0 to 1.
  final double confidence;

  factory Recognition.fromJson(Map<String, dynamic> json) => Recognition(
    recognized: json['recognized'] as bool? ?? false,
    name: json['name'] as String?,
    confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
  );
}

enum RecognitionErrorKind { network, server }

class RecognitionException implements Exception {
  const RecognitionException(this.kind, [this.message]);

  final RecognitionErrorKind kind;
  final String? message;

  bool get isNetwork => kind == RecognitionErrorKind.network;

  @override
  String toString() => 'RecognitionException($kind, $message)';
}

/// Identifies a landmark, statue or artifact in a photo. The app uses the
/// Gemini API for this (no custom model); tests and previews use a mock.
abstract class LandmarkRecognizer {
  /// [candidates] are the names in our database, so the answer can be
  /// matched back to a place.
  Future<Recognition> recognize(
    Uint8List photo, {
    required String mimeType,
    required List<String> candidates,
  });
}

/// [LandmarkRecognizer] backed by the Gemini API (multimodal
/// `generateContent`, JSON answer).
///
/// The key comes from `--dart-define=GEMINI_API_KEY=...` and never from
/// source control. For a release build the call should go through our
/// backend, so the key is not shipped inside the app.
class GeminiLandmarkRecognizer implements LandmarkRecognizer {
  GeminiLandmarkRecognizer({
    required this.apiKey,
    this.model = defaultModel,
    http.Client? client,
    this.timeout = const Duration(seconds: 30),
  }) : _client = client ?? http.Client();

  static const String apiKeyFromEnv = String.fromEnvironment('GEMINI_API_KEY');
  static const String modelFromEnv = String.fromEnvironment(
    'GEMINI_MODEL',
    defaultValue: defaultModel,
  );
  static const String defaultModel = 'gemini-2.5-flash';

  final String apiKey;
  final String model;
  final Duration timeout;
  final http.Client _client;

  Uri get _endpoint => Uri.https(
    'generativelanguage.googleapis.com',
    '/v1beta/models/$model:generateContent',
  );

  static String prompt(List<String> candidates) =>
      '''
You identify Egyptian landmarks, temples, statues and museum artifacts in photos for a tourism app.
Look at the photo and answer with JSON only:
{"recognized": true or false, "name": "English name", "confidence": number from 0 to 1}
Rules:
- Set recognized to false when the photo does not clearly show an Egyptian landmark, statue or artifact.
- When it matches one of these names, use that exact name: ${candidates.join('; ')}.
- confidence is how sure you are that the name is right.''';

  @override
  Future<Recognition> recognize(
    Uint8List photo, {
    required String mimeType,
    required List<String> candidates,
  }) async {
    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {
              'inline_data': {
                'mime_type': mimeType,
                'data': base64Encode(photo),
              },
            },
            {'text': prompt(candidates)},
          ],
        },
      ],
      'generationConfig': {
        'responseMimeType': 'application/json',
        'temperature': 0,
      },
    });
    final http.Response response;
    try {
      response = await _client
          .post(
            _endpoint,
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': apiKey,
            },
            body: body,
          )
          .timeout(timeout);
    } catch (e) {
      throw RecognitionException(RecognitionErrorKind.network, '$e');
    }
    if (response.statusCode != 200) {
      throw RecognitionException(
        RecognitionErrorKind.server,
        'HTTP ${response.statusCode}',
      );
    }
    return parseResponse(response.body);
  }

  /// Reads the model's JSON answer out of a `generateContent` response.
  static Recognition parseResponse(String body) {
    try {
      final json = jsonDecode(body) as Map<String, dynamic>;
      final candidates = json['candidates'] as List<dynamic>? ?? const [];
      if (candidates.isEmpty) return const Recognition.none();
      final parts =
          ((candidates.first as Map<String, dynamic>)['content']
                  as Map<String, dynamic>?)?['parts']
              as List<dynamic>? ??
          const [];
      final text = parts
          .map((p) => (p as Map<String, dynamic>)['text'] as String? ?? '')
          .join();
      final start = text.indexOf('{');
      final end = text.lastIndexOf('}');
      if (start < 0 || end <= start) return const Recognition.none();
      return Recognition.fromJson(
        jsonDecode(text.substring(start, end + 1)) as Map<String, dynamic>,
      );
    } on FormatException {
      throw const RecognitionException(
        RecognitionErrorKind.server,
        'Unreadable answer',
      );
    }
  }
}

/// Offline stand-in for Gemini: always "sees" [name] after [delay].
class MockLandmarkRecognizer implements LandmarkRecognizer {
  MockLandmarkRecognizer({
    this.name = 'Golden Mask of Tutankhamun',
    this.confidence = 0.98,
    this.delay = const Duration(milliseconds: 1800),
    this.failNextRequests = 0,
    this.failKind = RecognitionErrorKind.network,
  });

  /// Null: nothing recognized (Not recognized, 66:5604).
  String? name;
  double confidence;
  final Duration delay;
  int failNextRequests;
  RecognitionErrorKind failKind;

  @override
  Future<Recognition> recognize(
    Uint8List photo, {
    required String mimeType,
    required List<String> candidates,
  }) async {
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failNextRequests > 0) {
      failNextRequests--;
      throw RecognitionException(failKind);
    }
    final name = this.name;
    return name == null
        ? const Recognition.none()
        : Recognition(recognized: true, name: name, confidence: confidence);
  }
}
