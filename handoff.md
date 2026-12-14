# Handoff: Smart Trip, sections 7 to 10 and 14

## Current task
Section 14, **Get directions**, the last part of Smart Trip:
- Get directions within a city `104:10612` and between cities `104:10764`;
- Choose start point `104:10910`, Where to? `104:11044`;
- route screens: Metro `105:10962`, Uber / Careem `105:11115`, Taxi `105:11225`, Flight `105:11315`, Train `105:11397`, Sleeper train `105:11483`;
- states: GPS off `106:11241`, No ways `106:11341`, Offline `106:11426`, Couldn't load `106:11506`, Same place `106:11592`.

Earlier sections are committed on `smart_trip` (nothing pushed):
- Section 7 (My trips + Create trip) in `9ac70ee`.
- Section 8 (Plan review) in `c0a9f57`.
- Budget fit of the mock planner in `4fd5ea5`.
- Section 9 (Active trip & budget tracker) in `786c66c`.
- Section 10 (Edit trip & memories) in `eed4526`.

## Status: section 14 done, not committed
- All 15 frames are built with mock data.
- `flutter analyze` is clean. All 106 tests pass; 25 are new in `test/directions_test.dart`:
  - mock routes (metro with a change, ride when no station is near, between cities, no flight Luxor–Aswan, no ways, JSON);
  - Google Maps and Uber links;
  - `DirectionsProvider` states (location off → on, offline → retry, server error, same place, no ways, swap);
  - `ChoosePointProvider` (lists, city-limited search, saved);
  - screens: list → metro steps, taxi address, location off, offline, choose a start point, and Get directions from Active trip.
- Checked in a web preview at 375x812 against Figma: Get directions, Metro, Choose start point, GPS off.
- Not tested on a device: real GPS, and opening Google Maps / Uber / Careem.

## Flow
- Active trip → a place → **Get directions** (root navigator, no bottom nav) → From = my location, To = that place with its day.
- Tap From / To → **Choose start point** / **Where to?** → pick a row or shortcut → back with the new point; the swap button there swaps and goes back.
- Tap a way → its **route screen** → "Open in Google Maps" (metro uses transit, car modes use driving), or "Open Uber" / "Open Careem".

## Decisions (section 14)
- **Services:** `LocationService` (`lib/core/services/location_service.dart`) and `DirectionsRepository`, both registered in `main.dart` as mocks. `geolocator` is **not added yet**; `MockLocationService` always returns Old Cairo (or null when "off").
- **Mock routes** (`mock_directions_repository.dart`, replace with the backend/maps API):
  - Within a city: Metro (Cairo only, nearest station within 1.5 km, shortest path with an 8 min change penalty), Uber / Careem (Cairo only), Taxi.
  - Metro is recommended when it is at most 10 min slower than a car, else Uber / Careem, else Taxi.
  - Between cities: Flight (recommended when there is one), Train, Sleeper train. Luxor–Aswan has no flight, so the train is recommended. St Catherine has no ways (for the "No ways found" state).
- **Trip places** in the pickers are from today on (skipped places left out), with "Day N" badges.
- **Search** stays in the start/destination city until "Search in a different city".
- **Same place:** same id or under 50 m apart.
- **Careem** has no public link that takes a destination: the app opens `careem://`, or its Play Store page. Uber uses its universal link with the drop-off.
- **New note tones** on `TripNote`: `plain` (subtle) and `accent` (sand, for "… is recommended").

## Files changed (section 14)
**New**
- `lib/core/services/location_service.dart`
- `lib/features/directions/data/models/directions.dart`
- `lib/features/directions/data/repositories/directions_repository.dart`, `mock_directions_repository.dart`, `mock_directions_data.dart`
- `lib/features/directions/presentation/directions_navigation.dart`
- `lib/features/directions/presentation/screens/get_directions_screen.dart`, `choose_point_screen.dart`, `route_detail_screen.dart`
- `lib/features/directions/presentation/widgets/directions_widgets.dart`, `route_detail_widgets.dart`
- `lib/providers/directions_provider.dart`
- 13 icons in `assets/svg/icons/` (metro, car, taxi, plane, train, bed, circle_dot, arrow_up_down, locate_fixed, locate_off, languages, search_x, cloud_off)
- `test/directions_test.dart`

**Modified**
- `routes_manager.dart` (the 9 directions routes), `main.dart`.
- `active_trip_screen.dart`: "Get directions" opens the new screen with the place id.
- `external_links.dart`: Google Maps directions, Uber, Careem.
- `trip_cards.dart` (note tones), `strings.dart`, `dimens.dart`, `images.dart`.

## What's left
- **Commit** section 14. Smart Trip (sections 7 to 10 and 14) is then complete.
- Still placeholders: section 11 Scan, 12 Hotels, 13 Profile (including My Discoveries).
- **Questions for the designer (section 14):**
  - Texts with no frame: "Uber / Careem is recommended…", "Train is recommended: there are no direct flights…", the taxi-only note, "No places found" in the pickers, "No hotel saved for this city yet."
  - Where "My hotel" comes from (now: a sample hotel per city; it should come from the trip or the user's booking).
  - The Figma offline frame (`106:11426`) has its top bar at the bottom; the app keeps it on top.
  - Careem can't receive the destination.
  - The "→" in "Line 1 → Line 3" shows as a box in the web build only (the bundled Cairo font has no arrow); phones fall back to a system font.
- **Questions for the designer (sections 9 and 10):**
  - Lowering the budget takes from the extra fund first. Is that right?
  - The "cut too big" rule has no frame.
  - The interests sheet, ticket-category sheet, choose-place sheet and photo viewer have no frames.
  - Sharing a folder isn't designed.
  - What a finished trip can still edit (now: only the name).
  - Figma's folder sample says "5 places"; the app counts 4.
  - Skip rules, open-budget tracker, the amount-sheet texts, Figma's Day 3 total, and the Plan review "⋮" menu.
- **Real API:**
  - Replace `MockTripsRepository` and `MockDirectionsRepository` in `main.dart`.
  - Add `geolocator` behind `LocationService`, with the location permission asked in context.
  - Photo upload should send the image bytes (multipart) instead of data URIs.
- **Check on Android:** GPS, the gallery picker permission, and the Google Maps / Uber / Careem links (including the fallback to the Play Store when Careem is not installed).
- **Localization:** strings are still in `AppStrings` (English only). They should move to ARB files for Arabic/RTL.
