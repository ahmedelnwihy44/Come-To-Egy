import 'package:flutter/widgets.dart';

/// Rebuilds every open screen when the language changes, so texts read
/// from AppStrings switch at once and the navigation stack stays as it is.
class LocaleRefresh extends StatefulWidget {
  const LocaleRefresh({super.key, required this.locale, required this.child});

  final Locale locale;
  final Widget child;

  @override
  State<LocaleRefresh> createState() => _LocaleRefreshState();
}

class _LocaleRefreshState extends State<LocaleRefresh> {
  @override
  void didUpdateWidget(LocaleRefresh oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.locale != widget.locale) {
      void rebuild(Element element) {
        element.markNeedsBuild();
        element.visitChildren(rebuild);
      }

      (context as Element).visitChildren(rebuild);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
