import 'package:flutter/foundation.dart';

/// Bottom nav tabs (Figma 6:363). Scan is the floating Camera FAB, not a tab.
enum MainTab { home, smartTrip, hotels, profile }

/// Selected bottom nav tab of the main screen.
class MainNavProvider extends ChangeNotifier {
  MainTab _tab = MainTab.home;

  MainTab get tab => _tab;

  void select(MainTab tab) {
    if (tab == _tab) return;
    _tab = tab;
    notifyListeners();
  }

  /// Back to Home (e.g. after a new sign in).
  void reset() => select(MainTab.home);
}
