# Handoff: Smart Trip, sections 7 to 10

## Current task
Section 10, **Edit trip & memories**:
- Edit trip / raise budget `50:5124`;
- lower budget → "Which day should we reduce?" sheet `50:5240`;
- Memories / all folders `50:5396`;
- Trip folder `50:5510`.

Earlier sections are committed on `smart_trip` (nothing pushed):
- Section 7 (My trips + Create trip) in `9ac70ee`.
- Section 8 (Plan review) in `c0a9f57`.
- Budget fit of the mock planner in `4fd5ea5`.
- Section 9 (Active trip & budget tracker), the `CLAUDE.md` ML-model edit and the first version of this file in `786c66c`.

## Status: section 10 done, not committed
- All 4 frames are built with mock data.
- `flutter analyze` is clean. All 81 tests pass; 18 are new in `test/edit_trip_memories_test.dart`:
  - the mock backend rules (raise, lower, below spent, days, start date, finished trip);
  - `EditTripProvider` and `TripFolderProvider`;
  - screen tests: raise from Active trip, lower with the day sheet, below spent, Memories → folder → add photos → viewer, an empty folder, and "Add a memory photo" from Active trip.
- Checked in a web preview at 375x812 against Figma: Edit trip, Memories, Trip folder and the photo viewer.
- Not tested on an Android device or emulator. The real gallery picker (`image_picker`) has only been exercised through a fake in tests.

## Flow
- Active trip → pencil → **Edit trip** (root navigator, no bottom nav). Save pops back, the trip reloads and a "Trip updated" snackbar shows.
- Active trip → **Add a memory photo** (visited place) → gallery → snackbar "Photos added to Day N memories · View" → Trip folder.
- My trips → Memories → **Memories** (bottom nav visible) → a folder → **Trip folder** (root navigator, "Add photos" bar). Back refreshes the folder counts.
- My Discoveries opens `RoutesManager.myDiscoveries`, still a placeholder (section 13).

## Decisions (section 10)
- **New repository methods:** `updateTrip(tripId, TripChanges)`, `getMemories`, `getTripMemories`, `addMemoryPhotos(tripId, placeId, photos)`.
- **What can change:**
  - Before the trip starts: everything, including the start date.
  - During the trip: only days after today ("The AI will update Days 3–5"); the start date is locked; days can't go below today.
  - After the trip: only the name.
- **Raise budget:** the extra goes to the Fund (`extraFundEgp`), "ready for any day".
- **Lower budget:** taken from that extra fund first; the rest is cut from one upcoming day the user picks in the sheet (only days that can afford the cut are listed). The mock re-plans that day by swapping its priciest pending place for a cheaper one nearby, or dropping it.
- **Refused:** a budget below what was already spent, or a cut bigger than the extra fund plus the most expensive upcoming day. Save stays disabled and a red note explains why.
- **Added days:** the mock adds up to 2 priced places from the last day's region. The real ML model replaces this.
- **Budget currency:** the trip keeps the amount and currency the user typed ("Was 1,000 USD (EGP 50,000)"); conversion uses the daily rate.
- **Memories:**
  - One folder per trip: active, then completed, then upcoming. The cover is the first photo.
  - Photos can only be added to visited places. Scan photos carry a "Scan" tag.
  - "Add photos" goes straight to the picker when one place is shown, otherwise it asks which place.
  - Tapping a photo opens a full-screen viewer (swipe, pinch to zoom).
  - The folder's share button shows "Coming soon", like the other share buttons.
- **Photos** go through a `PhotoPicker` service (`lib/core/services/photo_picker.dart`), registered in `main.dart`, so tests use a fake. New dependency: `image_picker`.

## Files changed (section 10)
**New**
- `lib/features/smart_trip/data/models/memories.dart`
- `lib/features/smart_trip/data/repositories/mock_trip_edit.dart` and `mock_memories_data.dart`
- `lib/core/services/photo_picker.dart`, `lib/core/widgets/photo_viewer.dart`
- `lib/providers/edit_trip_provider.dart`, `lib/providers/memories_provider.dart`
- `lib/features/smart_trip/presentation/screens/edit_trip_screen.dart`, `memories_screen.dart`, `trip_folder_screen.dart`
- `lib/features/smart_trip/presentation/widgets/edit_trip_widgets.dart`, `memories_widgets.dart`
- `assets/svg/icons/upload.svg`
- `test/edit_trip_memories_test.dart`, `test/helpers/fake_photo_picker.dart`

**Modified**
- `active_trip.dart`: budget currency/amount, ticket category, interests, extra fund, edit rules, `TripChanges`.
- `trips_repository.dart`, `mock_trips_repository.dart`, `mock_active_trip_data.dart`.
- `active_trip_provider.dart` and `active_trip_screen.dart`: Edit trip and Add a memory photo.
- `track_sheets.dart`: the reduce-day sheet and the choose-place sheet.
- `budget_step.dart`: currency button, currency sheet and thousands formatter are now public for reuse.
- `smart_trip_navigation.dart`, `routes_manager.dart`, `main.dart`, `app_image.dart` (data URIs).
- `strings.dart`, `dimens.dart`, `images.dart`, `pubspec.yaml`.
- `test/active_trip_test.dart`: provides the photo picker.

## What's left
- **Commit** section 10.
- **Section 14** (Get directions) and My Discoveries (section 13) are still placeholders.
- **Questions for the designer:**
  - Lowering the budget takes from the extra fund first. Is that right?
  - The "cut too big" rule (more than the fund plus the priciest upcoming day) has no frame.
  - The interests sheet, ticket-category sheet, choose-place sheet and photo viewer have no frames.
  - Sharing a folder isn't designed.
  - What a finished trip can still edit (now: only the name).
  - Figma's folder sample says "5 places"; the app counts places that have photos or were visited (4).
  - From section 9: skip rules, open-budget tracker, the amount-sheet texts, Figma's Day 3 total, and the Plan review "⋮" menu.
- **Real API:** replace `MockTripsRepository` in `main.dart`; photo upload should send the image bytes (multipart) instead of the mock's data URIs.
- **Check on Android:** run it on an emulator or a device, including the gallery picker permission.
- **Localization:** strings are still in `AppStrings` (English only). They should move to ARB files for Arabic/RTL.
