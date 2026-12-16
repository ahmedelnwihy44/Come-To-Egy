import '../resources/data_ar.dart';
import '../resources/strings.dart';

/// Shows a piece of sample data (a place, hotel or city name, a review,
/// a tag …) in the app's language.
///
/// The mock repositories hold English data, the way the backend will. The
/// data itself stays English, so search, filters and ids keep working.
/// Only what the user sees is translated, at the moment it is shown, so
/// switching the language changes it at once. When the backend sends
/// localized data, this can return [text] as it is.
String tr(String text) {
  if (!AppStrings.isArabic || text.isEmpty) return text;
  return _arabic(text);
}

/// Text to search in: the data and its Arabic, so "معبد" finds
/// "Karnak Temple". Use with [searchQuery].
String searchText(String text) =>
    _normalize('$text ${text.isEmpty ? '' : _arabic(text)}');

/// A query ready to match against [searchText].
String searchQuery(String query) => _normalize(query.trim());

/// Lower case, and one form for the Arabic letters people type
/// differently (أ إ آ → ا, ة → ه, ى → ي).
String _normalize(String s) => s
    .toLowerCase()
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي');

String _arabic(String text) => _cache[text] ??= _translate(text);

/// Same as [tr] for a list (tags, cities).
List<String> trAll(Iterable<String> texts) => [for (final t in texts) tr(t)];

final Map<String, String> _cache = {};

String _translate(String text) {
  final exact = dataAr[text];
  if (exact != null) return exact;
  final rule = _rule(text.trim());
  if (rule != null) return rule;
  // "Luxor · West Bank", "Al Haram, Giza Plateau, Giza": translate parts.
  for (final (split, join) in [(' · ', ' · '), (', ', '، ')]) {
    if (!text.contains(split)) continue;
    final parts = text.split(split);
    final translated = parts.map(_translate).toList();
    var changed = false;
    for (var i = 0; i < parts.length; i++) {
      if (parts[i] != translated[i]) changed = true;
    }
    if (changed) return translated.join(join);
  }
  // "Near The Hanging Church": a translated name after a fixed word.
  final near = RegExp(r'^Near (.+)$').firstMatch(text);
  if (near != null) return 'بجوار ${_translate(near.group(1)!)}';
  return text;
}

/// Data that carries a number: "32 places", "EGP 1,700", "7 min walk".
String? _rule(String t) {
  RegExpMatch? m(String pattern) => RegExp(pattern).firstMatch(t);
  int n(RegExpMatch x, [int g = 1]) =>
      int.parse(x.group(g)!.replaceAll(',', ''));

  RegExpMatch? x;
  if ((x = m(r'^(\d+) places?$')) != null) {
    return AppStrings.placesCount(n(x!));
  }
  if ((x = m(r'^(\d+) (trips?|tours?)$')) != null) {
    final count = n(x!);
    final trips = x.group(2)!.startsWith('trip');
    final few = count >= 3 && count <= 10;
    final word = trips ? (few ? 'رحلات' : 'رحلة') : (few ? 'جولات' : 'جولة');
    return '$count $word';
  }
  if ((x = m(r'^EGP ([\d,]+)$')) != null) {
    return AppStrings.egpAmount(x!.group(1)!);
  }
  if ((x = m(r'^c\. (\d+) BC$')) != null) return 'حوالي ${x!.group(1)} ق.م';
  if ((x = m(r'^(\d+) BC$')) != null) return '${x!.group(1)} ق.م';
  if ((x = m(r'^(\d+) AD$')) != null) return '${x!.group(1)} م';
  if ((x = m(r'^(\d+)-star$')) != null) return '${x!.group(1)} نجوم';
  if ((x = m(r'^([\d.]+) km away$')) != null) {
    return 'على بُعد ${x!.group(1)} كم';
  }
  if ((x = m(r'^(\d+) min away$')) != null) {
    return 'على بُعد ${x!.group(1)} د';
  }
  if ((x = m(r'^(\d+) min (walk|by car|by boat|by car and boat)$')) != null) {
    const how = {
      'walk': 'مشيًا',
      'by car': 'بالسيارة',
      'by boat': 'بالمركب',
      'by car and boat': 'بالسيارة والمركب',
    };
    return '${x!.group(1)} د ${how[x.group(2)]}';
  }
  if ((x = m(r'^([\d.]+) ?(km|m|kg|cm)$')) != null) {
    const units = {'km': 'كم', 'm': 'م', 'kg': 'كجم', 'cm': 'سم'};
    return '${x!.group(1)} ${units[x.group(2)]}';
  }
  return null;
}
