# Handoff: Figma updates

## Current task
Apply the later Figma edits (file `Mobi4W2HKbnDEZIR5y8Vy8`) to the app built in sections 1 to 14. Branch `figma-updates`, made from `main` at `f90c0d3`. Nothing is committed yet. The Arabic-version frames and the admin dashboard are left out, as asked.

## Done
- **Colors:** turquoise became **Cairo Blue** (`blue50`–`blue900`, brand = blue400 #405DB8 light / blue300 dark). The neutral scale is now cool **Cairo Dust** (F8FAFC … 121926). Overlays and scrims are navy #06133D. All in `core/resources/colors.dart`; screens only use the semantic tokens, so nothing else changed.
- **Icons:** flag, ban, message-square (`assets/svg/icons/`, `AppIcons`).
- **Reviews, shared by places and hotels** (`core/models/review.dart`, `core/widgets/reviews/`, `features/reviews/`, `providers/reviews_provider.dart`):
  - `ReviewsController`: summary, filter chips, Helpful, report. The details page owns it and All reviews reuses it, so votes match on both pages.
  - Place details gets **Ratings & reviews** (270:10731) between Timeline and Related places: summary card, Write a review, chips, the first 2 reviews with Helpful and Report.
  - **Write a review** and **Review posted** moved from hotels and work for both: places (271:10909 / 271:11074) have no detail ratings, say "How was your visit?", "You visited as" and "Back to place".
  - **All reviews**: place 345:11407 and hotel 351:11882. The hotel's "See all" now opens this page instead of expanding in place.
  - **Report review** sheet (272:10861), **Visitor photo** (272:11124, opens from a place review photo), **Report photo** sheet (272:11152), **Thanks for reporting** (272:11256). Hotels keep the plain photo viewer and have no Report link, as in Figma.
  - `ReportsRepository` (mock) is registered in `main.dart`.
- **Related places** page (345:11550): Place details "See all" opens it (it used to open the category).
- **Most searched** page (220:10481): Home "See all" opens it; This week / This month / All time; ranks 1–3 in gold; bottom nav stays.
- `flutter analyze` is clean; all 160 tests pass (new: `test/reviews_test.dart`, plus provider tests for place reviews, related places and most searched).
- Checked in a web preview at 375x812 against Figma: Home colors, Most searched, Place details reviews, Visitor photo, Report photo + Thanks, place Write a review.

## What's left
- **Scan "Choose a photo" sheet (351:11614):** not built. It shows the phone's own album ("Recents · 248 photos") inside the app, which needs a new package (`photo_manager`) and photo-library permissions. Today the Gallery button opens the system picker (`image_picker`). Needs a decision.
- **Real API:** place reviews (`postPlaceReview`, `setPlaceReviewHelpful`), reports, related places and most searched are still mocks.
- CLAUDE.md §3 still lists the old turquoise / warm-grey tables.
- Arabic frames and admin dashboard: later pass.
