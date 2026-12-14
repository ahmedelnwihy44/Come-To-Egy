# Handoff: Smart Trip, sections 7 to 9

## Current task
Section 9, **Active trip & budget tracker**:
- paid less `49:3879`;
- paid more / over budget `49:4123`;
- edit or undo an amount (sheet) `49:4368`;
- future day locked `49:4499`;
- places still pending `49:4706`;
- midnight prompt `49:4918`;
- move a place to another day (sheet) `49:5046`.

Earlier sections are committed:
- Section 7 (My trips + Create trip) in `9ac70ee`.
- Section 8 (Plan review) in `c0a9f57`.
- Budget fit of the mock planner in `4fd5ea5`.

## Status: section 9 done, not committed
- All 7 frames are built with mock data, on branch `smart_trip`.
- `flutter analyze` is clean. All 63 tests pass.
  - 9 of them are new, in `test/active_trip_test.dart`: model, provider and three screen tests.
  - The screen tests cover today, past and locked days; edit, over budget and undo; and the midnight prompt with skip and move.
- I compared the screens with Figma in a web preview at 375x812. Checked: the Day 2 pending state, the locked Day 3, the paid Day 1, the edit sheet, over budget, the midnight prompt and the Move sheet.
- Not tested on an Android device or emulator.
- `CLAUDE.md` also has an uncommitted edit: the plan comes from the team's ML model, not Gemini.

## Flow
My trips → **Open trip** (or a trip row) → **Active trip**.
- It opens inside the Smart Trip tab, so the bottom nav stays visible.
- Back refreshes My trips, so its counts and fund match what was entered.
- The pencil in the top bar opens Edit trip (section 10, still a placeholder).
- **Get directions** and **Add a memory photo** open the placeholders for sections 14 and 10.

## Decisions (section 9)
- **The tracker comes from the repository.** New `TripsRepository` methods:
  - `getActiveTrip`
  - `markVisited`
  - `undoVisit`
  - `skipPlace`
  - `movePlace`
  - The mock keeps one tracker per trip. My trips cards are built from it, so both screens always agree.
- **Mock data:** Cairo & Luxor Highlights. Day 1 is yesterday (in tests, Thu 12 Mar 2026), 5 days, budget EGP 50,000.
  - It matches the pending frame `49:4706`: 4 of 14 places visited, spent EGP 9,600, fund +EGP 550.
  - My trips now shows these numbers too, instead of 5 of 12 and +EGP 500.
- **Money rules** (model `active_trip.dart`), per place:
  - The fund is expected − paid.
  - Spent is the sum of paid amounts.
  - Left is the budget − spent.
  - **Over budget** means the total fund is below 0.
- **Days:**
  - Places can be marked only today and on past days.
  - Future days are locked ("Locked until Sat 14 Mar").
  - The screen opens on today.
- **Saving is optimistic:** the change shows at once. If the backend fails, it is undone and a snackbar says so.
- **Midnight prompt:** shown once when the trip opens, if a past day still has pending places. It goes through them one by one ("Place 1 of 2").
  - **Skip:** the place is hidden. The fund goes up by its expected price, and the budget goes down by the same amount (Figma's text, taken literally).
  - **Move:** opens the Move sheet with today and future days. Each day shows its budget before → after. Closing the sheet brings the prompt back.
- **Amount sheet:** shows a green note when the user paid less than expected, a red one when they paid more, and a neutral one when they paid exactly the expected price. Figma shows only the "paid less" text; the other two follow its pattern.
- **Narrow screens / large text:** the fund pill (max 120 wide) and the footer links shrink with an ellipsis instead of overflowing.

## Files changed (section 9)
**New**
- `lib/features/smart_trip/data/models/active_trip.dart`: `ActiveTrip`, `TrackDay`, `TrackPlace`, `TrackStatus` and `DayTiming`.
- `lib/features/smart_trip/data/repositories/mock_active_trip_data.dart`: the three sample trips and `trackFromPlan`.
- `lib/providers/active_trip_provider.dart`.
- `lib/features/smart_trip/presentation/screens/active_trip_screen.dart`.
- `lib/features/smart_trip/presentation/widgets/active_trip_widgets.dart`: Fund Tracker, day tabs, day header, Track Place card and skeleton.
- `lib/features/smart_trip/presentation/widgets/track_sheets.dart`: the amount sheet, midnight prompt and Move sheet.
- `assets/svg/icons/`: `pencil`, `image`, `navigation`, `piggy_bank`, `moon`, `skip_forward`, `arrow_left_right` and `undo`, downloaded from Figma.
- `test/active_trip_test.dart`.

**Modified**
- `trips_repository.dart` and `mock_trips_repository.dart`: the tracker methods. `getTrips` is built from the trackers.
- `routes_manager.dart`: `activeTrip` now opens the real screen with its provider.
- `my_trips_provider.dart` and `my_trips_screen.dart`: a silent `refresh()` after coming back from a trip.
- `app_chip.dart`: optional leading icon.
- `app_badge.dart`: new `warning` type.
- `trip_cards.dart`: `TripNoteTone.error`.
- `strings.dart`, `dimens.dart`, `images.dart` and `colors.dart` (`overlayWhite25`).
- `test/smart_trip_test.dart`: My trips expects the tracker numbers.
- `trip_plan.dart`, `plan_review_widgets.dart` and `replace_place_sheet.dart`: `dart format` only.

## What's left
- **Commit** section 9 and the `CLAUDE.md` edit.
- **Section 10** (Edit trip, Memories) and **section 14** (Get directions) are still placeholders. The Active trip buttons already lead to them.
- **Questions for the designer:**
  - Skip: should the budget really drop by the skipped place's price, or should it only go to the fund?
  - Should skipped places be hidden, or shown greyed out as "Skipped"?
  - An open-budget active trip has no frame. Right now it shows "Open budget", no bar, and Left "—".
  - Text for "paid more" and "paid exactly" in the amount sheet.
  - Figma's Day 3 planned value (EGP 9,800) doesn't match its three places (EGP 1,850). The app shows the sum.
  - Plan review (section 8): what the "⋮" menu contains; whether "Remove a place" should ask which place; how an unavailable place looks after a manual price.
- **Real API:** replace `MockTripsRepository` in `main.dart` with an implementation in `api_services.dart`. The midnight cut-off should use Cairo time from the backend.
- **Check on Android:** run it on an emulator or a device.
- **Localization:** strings are still in `AppStrings` (English only). They should move to ARB files for Arabic/RTL.
