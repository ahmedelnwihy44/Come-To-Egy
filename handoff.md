# Handoff: Hotels, section 12

## Current task
Section 12, **Hotels**, on branch `hotels` (made from `developmenet` at `9921afa`, which has sections 1 to 11 and 14). Nothing is committed for section 12 yet. Nothing is pushed; the repo has no remote.

Frames:
- List `82:6389`, Search `95:7997`, Filters sheet `95:8162`;
- Hotel details `83:6546`;
- Write a review `85:6694`, Review posted `85:6865`;
- Booking.com `86:6823` (external page, opened in the browser).

## Status: section 12 built, not committed
- All frames are built. The Hotels tab has its own navigator; details, write review and review posted open above the bottom nav.
- `flutter analyze` is clean. All 136 tests pass; 10 are new in `test/hotels_test.dart`:
  - repository: city, search words, sheet filters and sort; recent searches; a posted review counts in the rating; unknown hotel;
  - providers: live count in the filters sheet; details error + retry, review filters, Helpful; write review rules and the 10-photo limit;
  - screens: list + city chips + filters sheet; search → list → clear; details → write a review → posted → back to the hotel.
- `test/main_screen_test.dart` now expects the Hotels list instead of the placeholder.
- Checked in a web preview at 375x812 against Figma: list, filters sheet, search, details (all sections), write a review, review posted.

## Flow
- List: the search bar opens Search. A popular city chosen there selects its city chip; other text becomes the list query, shown in the bar with a clear (x) button.
- The filter button and the "Recommended" sort link both open the Filters sheet (sort lives in the sheet). The sheet counts results live; Reset keeps the city chip.
- Details: address → Google Maps; nearby landmark → Place details; heart saves the hotel in Saved; "Book on Booking.com" → booking.com search for the hotel name and city.
- Write a review → Post → Review posted (replaces the form). "Back to hotel" reloads details with the new review first; "See my reviews" opens the My reviews route (placeholder until section 13).

## Decisions (section 12)
- "See all N" amenities and "See all" reviews expand in place, with "Show less".
- "N hotels found" is the real number of results.
- Rating words: 4.5+ Excellent, 4+ Very good, 3.5+ Good, 2.5+ Fair, else Poor. Review stars: 1 Poor … 5 Excellent.
- A review needs overall stars, "You travelled as", a title (80 max) and text (500 max). Detail ratings and photos (10 max) are optional.
- Reused: `DashedBorderPainter` (now public, with a colour), `FiltersTitleRow` and `FilterChipGroup` from the Home filters sheet.

## What's left
- Still a placeholder: section 13 Profile (My reviews, Saved hotels tab).
- **Questions for the designer (section 12):**
  - The list has no sort UI of its own; is opening the Filters sheet right?
  - The Booking.com link has no dates or guests, because the app has no date picker. Add one?
  - States with no frame: list loading / empty / error, no reviews, no reviews in a filter, post failed.
- **Real API:** replace `MockHotelsRepository` (hotels, details, recent searches, recently viewed, reviews with photo upload, helpful votes).
- **Localization:** strings are still in `AppStrings` (English only). They should move to ARB files for Arabic/RTL.
