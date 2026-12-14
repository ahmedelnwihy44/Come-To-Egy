# Handoff: Smart Trip, sections 7 and 8

## Current task
Section 8, **Plan review**: within budget `47:3278`, over budget `47:3506`, specific places (no budget) `47:3751`, Replace place sheet `47:3909`, and the sheet while searching `115:9648`.

Section 7 (My trips + Create trip, 7 screens) was done earlier and committed in `9ac70ee`.

## Status: section 8 done, not committed
- All 5 frames are built with mock data, on branch `smart_trip`.
- `flutter analyze` is clean and all 51 tests pass, including 5 new Plan review tests in `test/smart_trip_test.dart`.
- I compared the screens with Figma in a web preview at 375x812: within budget, over budget, the Replace sheet with a selection, and specific places.
- The searching state of the sheet and Save are only covered by tests.
- Not tested on an Android device or emulator.

## Flow
Wizard → Building your trip… → **Your plan** → Save plan.
- Saving goes back to My trips, refreshes the list (the new trip shows as Upcoming) and shows a "Plan saved" snackbar.
- Back from Your plan returns to the wizard.

## Decisions (section 8)
- **The plan comes from the repository.**
  - New methods on `TripsRepository`: `getPlan`, `getReplacementSuggestions`, `searchReplacementPlaces` and `savePlan`.
  - The mock builds the plan while it is being generated, so the counts on "Building your trip…" match the plan.
  - A 5-day plan has 12 places, one without a price, and costs EGP 46,850, as in Figma.
- **The plan is made by the team's own ML model** (behind the backend), not Gemini. Gemini is only for Scan.
- **The planner fits the plan to the budget**: expected cost ≤ budget.
  - The mock copies this (`_fitToBudget` in `mock_plan_data.dart`): it swaps the most expensive place for the next cheaper one in the same area, or drops it, until the plan fits.
  - EGP 50,000 keeps the Figma plan (EGP 46,850). EGP 40,000 swaps Abu Simbel for Philae (EGP 29,650).
- **Over budget stays as a fallback** (Figma `47:3506`). It shows when:
  - the user replaces a place with a pricier one or types a manual price;
  - the budget is too small for any plan (e.g. EGP 1,000).
  - To see it with the mock, use `MockTripsRepository(fitPlansToBudget: false)` with a budget under EGP 46,850.
- **Budget status is worked out, not stored**: over budget means the expected cost is above the budget.
- **Open budget** (no budget set in the wizard) shows an "Open budget" badge and the cost only. There's no Figma frame for this.
- **Day tabs:** the selected day shows its places. Below them, the *next* day is shown collapsed, as in Figma; tapping it opens that day.
- **Replace a place / Remove a place** (on the "Lower the cost" card) act on the most expensive place in the plan.
  - Over budget, that place gets the gold border and the hint line.
  - Remove (from the card or from a row) can be undone from the snackbar.
- **Manual price** for an unavailable place counts in the cost as soon as it is typed. The row stays in the Unavailable style, and its "Not in budget" line shows the typed amount instead.
- **Replace sheet:**
  - Typing in search replaces the AI suggestions with results.
  - Options cheaper than the current place show "Saves EGP x"; more expensive ones show "EGP x more".
  - The note under the list shows the new cost: green if it fits the budget, yellow if it is still over.
  - "Morning / afternoon / evening" in the sheet text comes from the place's start time.
- **The "⋮" button in the top bar** is in Figma but has no menu, so it does nothing for now.

## Files changed (section 8)
**New**
- `lib/features/smart_trip/data/models/trip_plan.dart`: `TripPlan`, `PlanDay`, `PlanPlace`, `ReplacementOption` and `PlanBudgetStatus`.
- `lib/features/smart_trip/data/repositories/mock_plan_data.dart`: sample places, prices, day templates and the suggestion list.
- `lib/providers/plan_review_provider.dart` and `lib/providers/replace_place_provider.dart`.
- `lib/features/smart_trip/presentation/screens/plan_review_screen.dart`.
- `lib/features/smart_trip/presentation/widgets/plan_review_widgets.dart`: summary card, Lower the cost card, day tabs, day header, Plan Place card, collapsed day card and skeleton.
- `lib/features/smart_trip/presentation/widgets/replace_place_sheet.dart`.
- `assets/svg/icons/`: `trash`, `more_vertical` and `triangle_alert`, downloaded from Figma.

**Modified**
- `trips_repository.dart` and `mock_trips_repository.dart`: the plan methods. Saved trips now appear in `getTrips`.
- `routes_manager.dart`: `planReview` now opens the real screen.
- `app_top_bar.dart`: optional `action` in the end slot.
- `app_badge.dart`: new `error` type.
- `app_snackbar.dart`: optional action, used for Undo.
- `trip_cards.dart`: `TripNote` now takes a `tone` (neutral, brand, warning, success) instead of `brand: true`. `interests_step.dart` was updated to match.
- `strings.dart`, `dimens.dart`, `images.dart` and `formatters.dart`:
  - `formatters.dart` adds `time24`, `duration` and `weekdayDayMonth`.
- `test/smart_trip_test.dart`: the wizard test now ends on the real plan review, and there are new provider and screen tests.

## What's left
- **Commit** section 8. Nothing from this section is committed yet, and neither is `handoff.md`.
- **Active trip** (section 9) and **Memories** (section 10) are still placeholders. "Open trip", the trip rows and the Memories row lead to them.
- **Questions for the designer:**
  - What the "⋮" menu on Your plan should contain.
  - Whether "Remove a place" should ask which place to remove instead of removing the most expensive one.
  - How an unavailable place should look after a manual price is entered.
- **Real API:** replace `MockTripsRepository` in `main.dart` with an implementation in `api_services.dart`.
- **Check on Android:** run it on an emulator or a device.
- **Localization:** strings are still in `AppStrings` (English only). They should move to ARB files for Arabic/RTL.
- **Chip labels:** decide whether the category chips should use Figma's longer names.
