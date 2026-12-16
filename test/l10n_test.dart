import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/utils/formatters.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => AppStrings.setLocale(const Locale('en')));

  test('English is the default language', () {
    expect(AppStrings.isArabic, isFalse);
    expect(AppStrings.navHome, 'Home');
    expect(AppStrings.placesCount(1), '1 place');
    expect(AppStrings.placesCount(4), '4 places');
    expect(Formatters.egp(2200), 'EGP 2,200');
    expect(Formatters.fullDate(DateTime(2026, 3, 12)), 'Thu, 12 Mar 2026');
  });

  test('Arabic texts, plurals and formats follow the Arabic Figma', () {
    AppStrings.setLocale(const Locale('ar'));
    expect(AppStrings.isArabic, isTrue);
    expect(AppStrings.navHome, 'الرئيسية');
    expect(AppStrings.placesCount(1), 'مكان واحد');
    expect(AppStrings.placesCount(2), 'مكانان');
    expect(AppStrings.placesCount(4), '4 أماكن');
    expect(AppStrings.placesCount(21), '21 مكان');
    expect(Formatters.egp(500), '500 ج.م');
    expect(Formatters.fullDate(DateTime(2026, 3, 12)), 'الخميس، 12 مارس 2026');
    expect(Formatters.compactCount(48200), '48.2 ألف');
    expect(AppStrings.routeArrow, '←');
  });
}
