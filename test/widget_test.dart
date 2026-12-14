import 'package:flutter_test/flutter_test.dart';

import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/main.dart';

void main() {

  testWidgets('Splash plays and opens onboarding', (tester) async {
    await tester.pumpWidget(const ComeToEgyApp());

    expect(find.text(AppStrings.tagline), findsOneWidget);

    // Animation (1.6 s) + hold (1 s) + fade transition.
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pump(const Duration(milliseconds: 1100));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.onboarding1Title), findsOneWidget);
    expect(find.text(AppStrings.skip), findsOneWidget);

    // Explore Now → slide 2.
    await tester.tap(find.text(AppStrings.exploreNow));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.onboarding2Title), findsOneWidget);
  });
}
