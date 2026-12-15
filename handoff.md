# Handoff: Profile, section 13

## Current task
Section 13, **Profile** (first Figma version only: 12 frames), on branch `profile`. The branch was made from `developmenet` at `c63d363`, which has sections 1 to 12 and 14. Nothing for section 13 is committed yet. Nothing is pushed (the repo has no remote).

Frames:
- Profile `87:6854`, Edit profile `88:7041`, Saved `88:7142`, My reviews `88:7304`;
- My interests `88:7485`, My Discoveries `88:7577`;
- Notification settings `89:7600`, Change password `89:7713`, Privacy `89:7798`, Help center `89:7918`;
- Delete account `98:8379` (centered dialog), Log out `98:8519` (bottom sheet).

Later Figma edits and the Arabic-version frames were left out, as asked. They are for a later pass.

## Status: section 13 built, not committed
- All 12 frames are built. The Profile tab now has its own navigator (root route `RoutesManager.profile`).
  - Saved and Memories open inside the tab, so the bottom nav stays visible.
  - The other pages open above the nav.
- Data comes from `MockProfileRepository` / `MockProfileData` behind `ProfileRepository`. State lives in `providers/profile_provider.dart`.
- New shared widgets: `AppToggle` (`core/widgets/app_toggle.dart`) and `AppButtonType.danger` (red button).
- New icons: route, scroll-text, log-out, camera, phone, bookmark-filled.
- Language switch: EN | عربي sets `MaterialApp.locale`, and the `flutter_localizations` delegates are added. Arabic flips the whole app to RTL, but texts stay English until ARB files exist.
- `flutter analyze` is clean. All 153 tests pass; 17 are new in `test/profile_test.dart`:
  - providers: profile, edit profile, my reviews, interests, discoveries, settings, change password, help;
  - screens: Profile tab, My reviews delete + Undo, Notification toggle, Delete account (type DELETE), Log out → Log in.
- `test/main_screen_test.dart` now expects the real Profile tab.
- Checked every frame in a web preview at 375x812 against Figma, plus RTL.

## Flow
- Profile menu:
  - My Trips → Smart Trip tab.
  - Memories / Saved → inside the tab.
  - My reviews, My interests, Notifications, Change password, Privacy, Help → full pages.
  - Delete account → dialog. Logout → sheet. Both go to Log in and reset the tab to Home.
- Edit profile:
  - Change photo → gallery.
  - Country → country picker; Date of birth → date picker.
  - Name and email are validated on Save. Save updates the Profile header.
- Saved:
  - Places / Hotels tabs, city chips.
  - The bookmark removes the item, with Undo. A card opens Place / Hotel details.
- My reviews:
  - Totals, then All / Landmarks / Hotels.
  - Delete removes the review, with Undo. The ⋮ menu offers Open place/hotel, Edit and Delete.
  - Tapping a photo opens the viewer.
- My interests: same tiles as onboarding, minimum 3. "Save interests" saves and goes back.
- My Discoveries:
  - Sort Newest / By place / By city.
  - A tile opens the photo viewer. "Scan a new place" opens the camera.
- Change password:
  - Live rules (8 chars, number, symbol).
  - A wrong current password shows an error under that field.
  - "Forgot your current password?" opens Forgot password.
- Help: search filters the FAQs, and one answer is open at a time. Email → mailto, hotline → tel:126.

## What's left
- **Questions for the designer (section 13):**
  - Pages with no frame, still placeholders: About ComeToEgy, Terms & Policies, Terms of use, Privacy policy.
  - My reviews "Edit": there is no edit-review frame, so it shows "Coming soon". Reuse the Write a review screen?
  - "Download my data" and the Discoveries share button: there is no frame, so they show "Coming soon".
  - The Profile frame shows "Ali mohamed"; the other frames use Sara Ahmed. The app uses Sara Ahmed.
  - States with no frame: loading / empty / error for Saved, My reviews and My Discoveries; failed saves.
- **Real API:** replace `MockProfileRepository`:
  - profile and photo upload, password, settings, interests, my reviews, discoveries, help, logout and delete account.
  - Hotel reviews posted in section 12 should also appear in My reviews (backend should unify).
- **Localization:** strings are still in `AppStrings` (English only). They should move to `app_en.arb` / `app_ar.arb` so the Arabic switch translates texts as well as layout.
