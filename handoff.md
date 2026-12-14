# Handoff: Scan / camera recognition, section 11

## Current task
Section 11, **Scan**, on branch `camera_recognition` (made from `developmenet`, which has Smart Trip, sections 7 to 10 and 14, up to `767e8d7`). Nothing is pushed; the repo has no remote.

Frames:
- Camera `66:5496`, Identifying `66:5552`, Not recognized `66:5604`;
- Result in a trip `67:5495`, not in a trip `68:5644`, tickets unavailable `76:6279`;
- save sheets `68:5857` / `68:6045`, saved state and toast `68:6239` / `68:6450`;
- Recent scans `76:6167`.

## Status: section 11 done and committed
- All frames are built. Recognition goes to Gemini when a key is set, and otherwise to a mock.
- `flutter analyze` is clean. All 126 tests pass; 20 are new in `test/scan_test.dart`:
  - Gemini request and answer parsing, and error mapping (with a fake HTTP client);
  - name matching, the 30-day list and the artifact details in the mock repository;
  - `ScanProvider`: camera, flash, recognized, not recognized, cancel, offline, camera denied, and the permission dialog pausing the app while the camera opens;
  - `ScanResultProvider`: trip match through the museum that shows the artifact, saving to the trip and to My Discoveries, details error;
  - `RecentScansProvider`: groups, filters, clear;
  - screens: camera → identifying → result → scan again, cancel, not recognized, camera denied + gallery, both save sheets, recent scans.
- Checked in a web preview at 375x812 against Figma: camera, identifying, result, save sheet, saved state, toast, recent scans, not recognized.
- The camera works on the Android emulator after a full `flutter run` (a hot restart is not enough after adding a native plugin).
- **Not tested yet:** a real phone, flash, a real Gemini call.

## Flow
- Scan FAB → **Camera** (root navigator, no bottom nav).
- Shutter, or Gallery → **Identifying** (frozen photo, sheet with Cancel).
- Then one of:
  - **Result**: the place page with the scanned photo, the "Recognized · 98% match" pill and the save card;
  - **Not recognized**: tips, Try again, Search by name (opens Search with the field focused);
  - offline or server error: a snackbar, and the camera stays open.
- **Save card**:
  - In a trip: "Add to trip memories" opens the sheet (trip or My Discoveries); "Save to My Discoveries instead" saves at once.
  - Not in a trip: "Save to My Discoveries" opens the sheet (My Discoveries, or plan a new trip); "Plan a trip with this place" opens Create trip.
  - When saved: the card shows "Saved to …  View" and a toast shows for 4 s. View opens the trip folder, or My Discoveries (still a placeholder, section 13).
- **Scan again** (bottom bar) goes back to the camera. **Recent** opens Recent scans; tapping a scan opens its result page.

## Decisions (section 11)
- **Gemini:**
  - The key comes from `--dart-define=GEMINI_API_KEY=…` and the model from `GEMINI_MODEL`. The default model is `gemini-2.5-flash`; check that this name is still current.
  - Without a key, `main.dart` uses `MockLandmarkRecognizer`, which always answers "Golden Mask of Tutankhamun" at 98%.
  - The prompt sends the candidate names from our catalog and asks for JSON `{recognized, name, confidence}`. Below 60% counts as not recognized.
  - **For a release build, the call should move behind the backend** so the key is not shipped in the app (CLAUDE.md: never put API keys in the app or source control).
- **Matching:** names are normalized (case, punctuation, a leading "The"), then aliases ("King Tut mask", "Deir el-Bahari"…), then a contains match.
- **Artifacts** (only the Golden Mask so far) live in `mock_scan_data.dart` with a host place (`grand_egyptian_museum`). A scan matches a trip that has the place or its host.
- **Which trip:** active first, then upcoming, then completed. The badge says "In your active trip", "In your upcoming trip" or "In a trip you went on".
- **Photos saved from a scan** go to that trip stop's memories even if the place isn't marked visited yet (`addMemoryPhotos(fromScan: true)`).
- **Camera:** `camera` package behind `CameraSource` (`lib/core/services/camera_source.dart`). It is released while another page covers the camera or the app is in the background. It is not released on `inactive`: the permission dialog makes the app inactive while the camera is opening, and CameraX throws if a camera is disposed before its preview is shown. When the camera is denied or missing, a message shows inside the frame and Gallery still works.
- **Recent scans** keep 30 days. The trash button asks before clearing.
- **Place details** now exposes `PlaceDetailsContent` (photo override, hero pill, card after the facts) and `TicketsBar(leading:)`, and the result page reuses them.
- New: `AppButtonType.accent` (sand button) and `FactIcon.hourglass / weight / ruler`.

## Files changed (section 11)
**New**
- `lib/core/services/landmark_recognizer.dart`, `camera_source.dart`
- `lib/features/scan/data/models/scan_record.dart`
- `lib/features/scan/data/repositories/scan_repository.dart`, `mock_scan_repository.dart`, `mock_scan_data.dart`
- `lib/features/scan/presentation/scan_navigation.dart`
- `lib/features/scan/presentation/screens/camera_screen.dart`, `scan_result_screen.dart`, `recent_scans_screen.dart`
- `lib/features/scan/presentation/widgets/camera_widgets.dart`, `scan_result_widgets.dart`
- `lib/providers/scan_provider.dart`
- `assets/images/places/golden_mask.jpg`; icons `scan`, `zap`, `zap_off`, `history`, `lightbulb`, `hourglass`, `weight`, `ruler`, `folder_plus`
- `test/scan_test.dart`

**Modified**
- `pubspec.yaml`: added `camera` and `http`.
- `AndroidManifest.xml`: INTERNET permission. The camera plugin adds the CAMERA permission itself.
- `Info.plist`: camera and photo library usage texts.
- `routes_manager.dart`: camera, scan result and recent scans routes. The separate `identifying` / `notRecognized` routes are removed because they are states of the camera screen.
- `main.dart`: `CameraSource`, `LandmarkRecognizer`, `ScanRepository`.
- `photo_picker.dart`: `pickPhoto()` for a single photo.
- Trips repository: `fromScan` on `addMemoryPhotos`.
- Place details screen and sections, `place_details_model.dart`.
- `app_button.dart`, `colors.dart`, `dimens.dart`, `images.dart`, `strings.dart`, `formatters.dart`, `test/helpers/fake_photo_picker.dart`.

## What's left
- Still placeholders: section 12 Hotels, section 13 Profile (including My Discoveries, where "View" goes).
- **Questions for the designer (section 11):**
  - Texts and states with no frame: camera denied / unavailable, the offline snackbar, the clear-recent dialog, empty Recent scans, the upcoming / past trip badges.
  - Should "Add to trip memories" save at once, or open the sheet as it does now?
  - Which trip wins when the place is in more than one?
  - The Figma frame puts the viewfinder 196 px from the top; on short screens the app moves it up.
- **Real API:**
  - Move the Gemini call to the backend.
  - Replace `MockScanRepository` (scan history, photo upload, artifact catalog).
- **Check on a phone:** camera preview fit and rotation, flash, camera and gallery permissions, a real Gemini answer.
- **Localization:** strings are still in `AppStrings` (English only). They should move to ARB files for Arabic/RTL.
