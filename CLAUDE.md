# CLAUDE.md: ComeToEgy (Flutter mobile app)

This file tells Claude Code what this app is, how it should look, and how it should behave.
The UI design is finished in Figma and is the single source of truth for every screen.
When a detail here and the Figma file disagree, Figma wins; ask before inventing UI.

- Figma file key: `Mobi4W2HKbnDEZIR5y8Vy8` (pages: Foundations, Components, Screens)
- All screens live on the page **Screens / Splash, Onboarding & Auth**, grouped in numbered sections (1 to 14, plus 6b).
- Design frame size: **375 x 812** logical pixels. Treat 1 Figma px = 1 Flutter logical pixel; scrollable screens are taller in Figma.
- If the Figma MCP server is available, use `get_screenshot` / `get_design_context` with the node ids listed below before building a screen.

---

## 1. What the app is

**ComeToEgy** is an AI-powered tourism app for visitors to Egypt (graduation project). Core features:

1. **Discover**: browse top-rated landmarks, categories (Pharaonic, Islamic, Coptic, Temples, Museums, Nile Cruises, Sea & Beaches, Free Tours, Historic Streets, Greco-Roman), search, and place details.
2. **Smart Trip**: an AI trip planner. The user enters days, nationality/ticket category, interests (or specific places) and an optional budget. Our own **ML model** (behind the backend, not Gemini) builds a day-by-day plan with expected ticket prices that costs at most the budget. During the trip the user tracks real spending against the plan (budget tracker with a "fund").
3. **Get directions**: multi-modal transport per trip place: Metro, Uber/Careem, Taxi inside a city; Flight, Train, Sleeper train between cities. Opens Google Maps / Uber / Careem.
4. **Scan (camera recognition)**: point the camera at a landmark, statue or artifact; the app identifies it using the **Gemini API** (no custom ML model) and shows a full place page. The photo can be saved to trip Memories or to "My Discoveries".
5. **Hotels**: list, search, filter, hotel details, in-app community reviews; booking opens **Booking.com**.
6. **Profile**: account, saved places, reviews, interests, memories, settings, language (EN / Arabic).
7. Community data: ratings, reviews and user photos for landmarks and hotels.
8. Ticket booking for attractions opens the official site **egymonuments.com**.

Target users are non-Arabic-speaking tourists, so default UI language is English, with full Arabic (RTL) support.

---

## 2. Tech stack and project structure

This is a **Flutter (Dart)** app with **Provider** for state management. Follow the existing folder structure; do not introduce another state-management library or restructure folders without asking.

```
lib/
  main.dart                     # app entry, MultiProvider, MaterialApp (theme, routes)
  api/
    api_services.dart           # all HTTP calls to the backend
    models/                     # request/response models (fromJson/toJson)
  config/
    theme_manager.dart          # ThemeData light + dark built from AppColors / AppTextStyles
  core/
    models/                     # shared app models
    resources/
      colors.dart               # AppColors (primitives + semantic tokens, section 3)
      images.dart               # AppImages (asset path constants)
    routes/
      routes_manager.dart       # route names + onGenerateRoute
  features/                     # one folder per feature/screen
    splash/  home/  details_screen/  ...
  providers/                    # ChangeNotifier providers per feature
```

Conventions:
- One folder per feature under `lib/features/<feature>/` containing the screen file and a `widgets/` subfolder for that feature's widgets. Suggested new features: `onboarding/`, `auth/`, `search/`, `category/`, `notifications/`, `smart_trip/`, `directions/`, `scan/`, `hotels/`, `profile/`. Place details lives in the existing `details_screen/`.
- Reusable widgets from section 4 go in `lib/core/widgets/` (create it if missing).
- Add text styles in `lib/core/resources/text_styles.dart` (`AppTextStyles`) and spacing/radius/shadows in `lib/core/resources/dimens.dart` (`AppSpacing`, `AppRadius`, `AppShadows`) if they don't exist yet.
- Every route name goes in `routes_manager.dart` (e.g. `Routes.home`, `Routes.placeDetails`); navigate with `Navigator.pushNamed` and pass arguments as typed objects.
- State: a `ChangeNotifier` per feature in `providers/`, registered in `main.dart`; screens read with `context.watch` / `Consumer` and call `api_services.dart` through the provider, never directly from widgets.
- Useful packages (add only when needed, check `pubspec.yaml` first): `google_fonts` or bundled fonts, `cached_network_image`, `camera` + `image_picker` (Scan), `google_generative_ai` or a backend call (Gemini), `geolocator` (location), `url_launcher` (Maps, Uber, Careem, Booking.com, egymonuments.com), `PageView` or `carousel_slider` (banner), `shimmer`, `intl` + `flutter_localizations` (Arabic/RTL, number and date formats), `shared_preferences` (session, language, recent searches).
- Never hard-code API keys; load them from `--dart-define` or a git-ignored config.

---

## 3. Design tokens

Put these in `core/resources/colors.dart` and build `ThemeData` light + dark in `config/theme_manager.dart`. Never hard-code hex values in screens: use the semantic tokens.

Suggested shape:

```dart
class AppColors {
  // primitives
  static const turquoise600 = Color(0xFF0E7C86);
  static const sand500 = Color(0xFFD4A24C);
  static const neutral50 = Color(0xFFFAF8F5);
  // ... all primitives from 3.1
}

/// Semantic tokens; one instance for light, one for dark (ThemeExtension).
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  final Color bgCanvas, bgSurface, bgSubtle, bgBrand, bgAccent, textPrimary, textSecondary, borderDefault; // ...
  // light: bgCanvas = AppColors.neutral50, bgBrand = AppColors.turquoise600, ...
  // dark:  bgCanvas = AppColors.neutral900, bgBrand = AppColors.turquoise300, ...
}
// usage: Theme.of(context).extension<AppSemanticColors>()!.bgBrand
```

Also map the main ones into `ColorScheme` (primary = bg/brand, secondary = bg/accent, surface = bg/surface, error = text/error) so Material widgets look right.

### 3.1 Primitive palette

| Scale | 50 | 100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900 |
|---|---|---|---|---|---|---|---|---|---|---|
| turquoise (brand) | #EEF8F8 | #D3EEEF | #A8DCDF | #74C4C9 | #3FA6AE | #1A8F99 | **#0E7C86** | #0B646C | #094C52 | #063337 |
| sand (accent / gold) | #FBF6EC | #F5E9D0 | #EDD6A8 | #E4C07E | #DBAE60 | **#D4A24C** | #B5863A | #8D6522 | #5F4517 | #31240C |
| neutral (warm grey) | #FAF8F5 | #F2EFEA | #E4E0D9 | #CEC8BF | #A8A196 | #736C63 | #5F5950 | #47423B | #2E2A25 | #1C1916 |
| green (success) | #EDF7F1 | #D2EDDC | #A6DAB9 | #73C293 | #43A56F | #24995A | #1B7F46 | #166638 | #11512D | #0B331C |
| red (error) | #FCEFEE | #F8D8D5 | #F0B0AB | #E5837C | #DB5B52 | #D13B32 | #B3302A | #8E2520 | #681C17 | #3B0F0C |
| yellow (warning) | #FEF8E7 | #FCEDC2 | #F8DB8A | #F2C552 | #EBB02A | #E3A008 | #B98207 | #8F6505 | #654704 | #3B2A02 |

base/white #FFFFFF, base/black #000000.

### 3.2 Semantic colors (Light / Dark)

| Token | Light | Dark |
|---|---|---|
| bg/canvas (screen background) | neutral/50 | neutral/900 |
| bg/surface (cards, sheets) | white | neutral/800 |
| bg/subtle (search field, chips) | neutral/100 | neutral/700 |
| bg/brand (primary button, FAB) | turquoise/600 | turquoise/300 |
| bg/brand-pressed | turquoise/700 | turquoise/200 |
| bg/brand-subtle | turquoise/50 | turquoise/900 |
| bg/accent (gold button, e.g. "View details") | sand/500 | sand/400 |
| bg/accent-pressed | sand/600 | sand/300 |
| bg/accent-subtle | sand/50 | sand/900 |
| bg/success-subtle / error-subtle / warning-subtle | green/50 / red/50 / yellow/50 | green/900 / red/900 / yellow/900 |
| bg/disabled | neutral/200 | neutral/700 |
| bg/inverse | neutral/900 | neutral/50 |
| text/primary | neutral/900 | neutral/50 |
| text/secondary | neutral/600 | neutral/300 |
| text/tertiary | neutral/500 | neutral/400 |
| text/disabled | neutral/400 | neutral/500 |
| text/brand | turquoise/600 | turquoise/300 |
| text/accent | sand/700 | sand/300 |
| text/on-brand | white | neutral/900 |
| text/on-accent | neutral/900 | neutral/900 |
| text/inverse | white | neutral/900 |
| text/success / error / warning | green/600 / red/600 / yellow/700 | green/300 / red/300 / yellow/300 |
| border/default | neutral/200 | neutral/700 |
| border/strong | neutral/300 | neutral/600 |
| border/focus | turquoise/600 | turquoise/300 |
| border/error | red/600 | red/300 |
| icon/primary / secondary | neutral/900 / neutral/600 | neutral/50 / neutral/300 |
| icon/brand | turquoise/600 | turquoise/300 |
| icon/on-brand | white | neutral/900 |
| icon/rating (stars) | sand/500 | sand/400 |
| icon/success / error / warning | green/600 / red/600 / yellow/500 | green/300 / red/300 / yellow/400 |

### 3.3 Typography

Fonts (Google Fonts; bundle in `assets/fonts/` and declare in `pubspec.yaml`, or use the `google_fonts` package): **Cairo** (all UI text, supports Arabic) and **Cinzel** (brand wordmark and hero landmark titles only).

| Style | Font | Size / line height |
|---|---|---|
| Display/32 Bold | Cairo Bold | 32 / 48 |
| Heading/24 Bold | Cairo Bold | 24 / 36 |
| Heading/20 SemiBold | Cairo SemiBold | 20 / 32 |
| Body/16 Regular | Cairo Regular | 16 / 26 |
| Body/16 SemiBold | Cairo SemiBold | 16 / 26 |
| Body/14 Regular | Cairo Regular | 14 / 22 |
| Body/14 SemiBold | Cairo SemiBold | 14 / 22 |
| Caption/12 Regular | Cairo Regular | 12 / 18 |
| Caption/12 SemiBold | Cairo SemiBold | 12 / 18 |
| Display/Brand 24 | Cinzel Bold | 24 / 30, letter spacing 3 (used uppercase, e.g. "PYRAMIDS OF GIZA" on the Home banner and "ComeToEgy" logo) |

Letter spacing 0 for all Cairo styles. In Flutter, `height` = lineHeight / fontSize (e.g. 16/26 → `height: 1.625`). Expose them as `AppTextStyles.display32Bold`, `heading24Bold`, `heading20SemiBold`, `body16Regular`, … `brand24` and set `textTheme` in `theme_manager.dart`; apply colors from the semantic tokens with `copyWith(color: …)`.

### 3.4 Spacing, radius, elevation

- Spacing scale (logical px): 0, 4, 8, 12, **16** (default screen horizontal padding), 24 (gap between sections), 32, 40, 48, 64.
- Radius: none 0, xs 4, sm 8, md 12, lg 16 (cards), xl 24 (bottom sheets, hero banner), full 999 (pills, chips, avatars, search bar, FAB).
- Shadows:
  - sm: y1 blur2 6% + y1 blur3 8% black (chips, small cards)
  - md: y4 blur12 8% + y2 blur4 4% (cards, search bar)
  - lg: y12 blur32 12% + y4 blur8 6% (bottom sheets, bottom nav, FAB)
- Minimum touch target 48 x 48. Implement shadows as `List<BoxShadow>` constants in `AppShadows` (sm, md, lg) using black with the opacities above.

### 3.5 Icons

Outline icon set, size 24 default, 20 inside chips/meta rows, stroke style (Lucide/Material Symbols Outlined look). Rating star is filled with icon/rating.

---

## 4. Component library (Figma page "Components")

Build these as reusable widgets in `lib/core/widgets/` (e.g. `AppButton`, `AppChip`, `LandmarkCard`, `AppBottomNav`) before building screens. Sizes below are logical pixels.

**Base**
- **Button**: variants Primary (bg/brand, white text), Secondary (outline/tonal brand), Accent (sand/500, dark text), Ghost (text only). Sizes Large 52 and Small 40, radius full/lg. States Default, Pressed, Disabled. Optional leading/trailing icon.
- **Icon Button**: Filled / Tonal / Outline / Plain, circular. White circular buttons are used over images (back, share, favourite/heart, bookmark).
- **Chip**: interests, filters, transport modes; selected (bg/brand + white) and unselected (surface + border).
- **Badge**: small status pills ("Open now" green, "Recommended", "Pending", "Visited", "Upcoming", "Over budget" red, "Within budget" green, "Unavailable", "Next door", "#1 Top rated in Egypt").
- **Input**: label above field, placeholder, states Default / Focused (border/focus) / Filled / Error (border/error + message) / Disabled. Variants for password (eye toggle), phone (country code), currency (USD/EGP prefix).
- **Card**: Elevated / Outlined / Filled.
- **Rating Stars**: 0 to 5; small display version, large input version (write review). **Rating Summary**: star + "4.9 (48.2k reviews)".
- **Top Bar**: Default (back + title), Large (Home greeting), Over image (transparent with white circular icon buttons).
- **Bottom Nav**: 5 slots: Home, Smart Trip, **Scan (floating circular Camera FAB in the center, bg/brand, raised above the bar)**, Hotels, Profile. Selected item uses brand color + label. Nav Item and Camera FAB are separate components.
- **Map Pin**: Landmark / Hotel / Restaurant / Transport / User location.

**Composite**
- **Landmark Card**: Vertical (carousel, image on top, heart button) and Horizontal (list row: image left, name, area, rating, reviews, "Open now" badge).
- **Landmark Card Compact** (150 x 208): Most searched carousel: image, heart, name, pin + city, rating · "12.4k searches".
- **Hotel Card**: photo, name, rating (count), area + distance, tags (5-star, Nile view, Pool), "View details".
- **Recognition Result Sheet**: scan result bottom sheet.
- **Trip Day Card**, **Booking Card**, **Route Option** (Metro / Uber-Careem / Taxi / Flight / Train / Sleeper train, with "Recommended" variant).
- **Plan Place** (plan review row: name, time · duration, "Expected EGP 2,200", Replace / Remove; Unavailable variant "Not in budget" + "Enter price manually").
- **Track Place** (active trip row: states Pending (enter amount), Paid/Visited (amount + "+200 to fund", Add a memory photo, Get directions), Upcoming (locked until that day)).
- **Fund Tracker** card: Trip budget, status badge (On track / Over budget), Spent, Left, Day x of y, Fund (+EGP 500 green or −EGP 500 red).
- Local screen components: Status Bar, Logo, Segmented Tab (Log In | Sign Up), Page Dots, Checkbox, OTP Cell, Social Button ("Continue with Google"), Social Square, **Interest Tile** (image + label, selected state), **Category Tile** (166 x 140, image + name + "32 places"), **Category Mini Tile** (62 x 88 circle image with gold ring + label), **Search Bar** (pill, search icon, placeholder, filter icon button), **Section Header** (title + "See all" link in brand color), **Top Rated Banner**, **Notification Item**, **Brand Mark**.

---

## 5. Navigation and user flow

```
Splash (animated) → Onboarding (4 slides) → Pick interests (min 3) → Auth (Log In | Sign Up)
   Sign Up → Verify OTP → Home
   Log In → Home
   Forgot password → Verify OTP → Set new password → Log In

Main (bottom nav):
  Home ─┬─ Search results ─ Place details
        ├─ All categories ─ Category details ─ Place details
        ├─ Filters (bottom sheet)
        ├─ Notifications
        └─ Top rated banner / Most searched card ─ Place details
  Smart Trip ─┬─ My trips ─ Create trip (3 steps) ─ Generating ─ Plan review ─ Active trip
              ├─ Active trip ─ Get directions ─ Route detail ─ Google Maps / Uber / Careem
              ├─ Edit trip
              └─ Memories ─ Trip folder
  Scan (FAB) ─ Camera ─ Identifying ─ Result (in trip / not in trip) or Not recognized
              └─ Recent scans
  Hotels ─ List ─ Search / Filters ─ Hotel details ─ Write review ─ Review posted
                                                  └─ Booking.com (external)
  Profile ─ Edit profile, Saved, My reviews, My interests, My Discoveries,
            Notifications settings, Change password, Privacy, Help center,
            Delete account (sheet), Log out (sheet)
```

Bottom nav is visible on main tab screens (Home, Category, Search results, Notifications, Smart Trip lists, Active trip, Memories, Hotels list, Profile, Saved). It is hidden on Auth, onboarding, create-trip wizard, plan review, scan camera, place/hotel details and directions.

---

## 6. Screens

Node ids are Figma frame ids. Example data below (names, prices, counts) is sample content from the design; real values come from the backend.

### 6.1 Splash (section 1)
- `20:341` Start, `20:368` Reveal, `20:395` Brand. Teal (bg/brand) full-screen.
- Animation: 0.0 s teal screen, mark hidden → after 0.5 s the Brand Mark pops in and a sun glow expands → after 0.4 s the "ComeToEgy" wordmark (Cinzel), tagline "Your smart travel companion in Egypt" and a loader slide in. Implement with `AnimationController` + `ScaleTransition` / `FadeTransition` / `SlideTransition` in `features/splash/`, then route to Onboarding (first launch) or Home (logged in).

### 6.2 Onboarding (section 2)
- 4 slides with full-bleed image, title, body, Page Dots, Skip (top right), Back / Next:
  1. `20:426` "Discover Egypt Like Never Before" (button "Explore Now")
  2. `20:459` "Plan Your Trip with AI"
  3. `20:503` "Point, Snap, Discover"
  4. `20:543` "Stay, Rate and Share"
- `24:809` **Pick interests**: "What are you into?" grid of Interest Tiles (Pharaonic, Islamic, Coptic, Museums, Temples, Historic Streets, Greco-Roman, Nature & Beaches). Pick at least 3; button "Continue · 3 selected" disabled until 3.

### 6.3 Auth (sections 3, 4)
- `21:453` **Log In** and `21:551` **Sign Up** share one screen: logo, "Get Started now", Segmented Tab Log In | Sign Up.
  - Log In: Email, Password, Remember me checkbox, Forgot password?, primary Log In, "Or login with" social buttons (Google etc.).
  - Sign Up: Full Name, Email, Password (at least 8 characters), Nationality (dropdown), Phone Number (country code + number).
- `21:720` **Verify OTP**: 6 OTP cells, "Enter the 6-digit code we sent to +20…", resend countdown "Resend in 00:45", Verify.
- `21:776` **Forgot password**: email or phone, Send code, Back to login.
- `21:839` **Set new password**: new + confirm, rules hint, Save password.
- Validate inline using Input Error state.

### 6.4 Home (section 5): `36:813`
Top to bottom, 16 px side padding, bg/canvas:
1. Large top bar: "Welcome back, Sara" (Body/14 secondary) + "Explore Egypt" (Heading/24 Bold); right side bell icon button (→ Notifications) and circular avatar (→ Profile).
2. **Search Bar** (pill, bg/subtle): "Search landmarks or categories" + brand filter icon button (→ Filters sheet).
3. Section "Top rated in Egypt": **auto-sliding banner carousel** (Top Rated Banner, radius xl, full-width, ~176 tall, `PageView` with an auto-play timer) of the top 5 landmarks: photo with dark gradient, badge "#1 Top rated in Egypt" (star), Cinzel uppercase name, rating (reviews) · city, gold Accent button "View details →" (→ Place details), page indicator dots bottom right.
4. Section "Categories" + "See all" (→ All categories): horizontal row of **Category Mini Tiles** (circular photo with gold ring + label): Pharaonic, Islamic, Coptic, Temples, Museums, …
5. Section "Most searched" + "See all": horizontal carousel of **Landmark Card Compact** (heart toggle, name, city, rating · "12.4k searches").
6. Bottom nav, Home selected.

Related Home screens:
- `37:979` **Search results** (query "temple"): "Showing results for …", Categories block (matching categories as cards), Landmarks list (Horizontal Landmark Cards with rating, reviews, Open now).
- `109:11875` **All categories**: 2-column grid of Category Tiles with counts (10 categories).
- `110:11989` **Filters** bottom sheet over Home: Reset, Sort by (Recommended / Top rated / Nearest to me), Category chips, apply button.
- `110:12215` **Notifications**: "Mark all as read", grouped Today / Earlier; Notification Items with icon, title, time, body (trip plan ready, booking confirmed, budget alert 80%, review likes, new places, weather tip, translation pack). Unread items highlighted.

### 6.5 Category details (section 6)
One template for all categories: `37:1233` Pharaonic, `39:1362` Islamic & Religious, `39:1515` Coptic, `39:1668` Temples, `39:1821` Museums, `39:1974` Nile Cruises, `39:2127` Sea & Beaches, `39:2280` Free Tours, `39:2433` Historic Streets, `39:2586` Greco-Roman.
- Hero image header with back button, title, "32 places · Giza, Luxor, Aswan", short description.
- City filter chips (All + 3 cities), count + sort ("Top rated").
- List of Horizontal Landmark Cards (badge "Open now", "Daily", "Year-round" etc.). Tap → Place details.

### 6.6 Place details (section 6b): `126:9827` (tickets available), `126:10063` (tickets unavailable)
Same layout as the scan Result page but **without** the scan/recognition header and **without** save-to-memories.
1. Full-width hero photo (~300 tall) with Over-image top bar: back (left), share + favourite heart (right).
2. Content sheet with rounded top corners (xl) overlapping the photo:
   - Category badges: "Pharaonic · Landmark" (accent-subtle) and era badge "4th Dynasty".
   - Title (Heading/24 Bold), location link with pin + external-link icon ("Giza Plateau · Giza", **opens Google Maps**).
   - Rating Summary + "Open now" badge.
   - 3 fact cards in a row (icon in brand-subtle square + value + label): e.g. "c. 2560 BC / Built", "146 m / Great Pyramid", "3 + Sphinx / Pyramids".
   - **Overview** card: text, "Read more".
   - **Timeline** card: vertical line with gold dots (last one brand), year (accent) + event.
   - **Related places** + "See all": horizontal cards with tag ("Next door", "2 km away"), bookmark button, name, area, rating, price ("Included", "EGP 1,700", "Free").
3. **Sticky bottom bar**: full-width Primary button **"Book tickets"** (ticket icon) → opens egymonuments.com.
   - **Tickets unavailable state** (`126:10063`): info note "No tickets found for this place on egymonuments.com right now…" and the button shown disabled as "Tickets unavailable".

### 6.7 Smart Trip (sections 7 to 10, 14)

**My trips** `46:2941`: Active trip card (name, dates · days · ticket type, "Day 2 of 5", "5 of 12 places visited", Budget / Spent / Fund, "Open trip"), "Plan a new trip" button, Other trips (Upcoming / Not active / Completed with memories count), note "Only one trip can be active at a time", Memories entry.

**Create trip wizard** (no bottom nav, step indicator "Step x of 3"):
- Step 1 Details: `46:3138` (Foreign) / `115:9525` (Egyptian). Trip name, Start date, Number of days (shows date range), Nationality segmented (Egyptian | Foreign), Ticket category radio cards: Foreign → Tourist / Foreign Student; Egyptian → Egyptian Adult / Egyptian Student.
- Step 2 Interests: `46:3254` choose mode: **Specific places** | **Categories** | **No preference**. Categories mode shows category chips ("3 selected").
- `46:3357` Specific places mode: search landmarks by name, selected list ("4 places selected"). In this mode **there is no budget step** (wizard becomes 2 steps; cost is computed from chosen places) and the button is "Generate my plan".
- Step 3 Budget `46:3490`: toggle "Set a budget" vs "Open budget". Amount in the user's currency (USD …) converted live to EGP ("1 USD = 50.00 EGP", "EGP 50,000", "EGP 10,000 / day", "Rate updated today"). Button "Generate my plan".
- `46:3583` **Generating plan**: loading screen "Building your trip…" with a checklist of AI steps (picking places, finding prices, arranging days, checking budget) and Cancel.

**Plan review** (section 8):
- `47:3278` Within budget: summary card (badge Within budget, Expected cost vs Budget, "EGP 3,150 left"), warning that unpriced places aren't counted, Day tabs (Day 1…5), per-day header (city · places, Day total), Plan Place rows with Replace / Remove, unavailable-price row with "Enter price manually". Button "Save plan".
- `47:3506` Over budget: red badge, "EGP 4,300 over your budget", "Lower the cost" card with Replace a place / Remove a place, highlight of the most expensive place, button "Save plan anyway".
- `47:3751` Specific places (no budget): "Total cost of your places", "Happy with this total?".
- `47:3909` Replace place bottom sheet: AI cheaper suggestions + "Or search for a place yourself"; `115:9648` searching state.

**Active trip & budget tracker** (section 9):
- Fund Tracker card on top, Day tabs ("Day 1 · Today"), per-day Planned vs Paid, Track Place rows.
- `49:3879` paid less → "+200 to fund" (green), fund +EGP 500.
- `49:4123` paid more → Over budget, "−500 over plan" (red) + advice text.
- `49:4368` Edit or undo an entered amount (sheet).
- `49:4499` Future day locked: "Locked until Sat 14 Mar", places Upcoming.
- `49:4706` Places still pending: "Enter amount"; rule: unmarked places at midnight (Cairo time) are skipped.
- `49:4918` Midnight prompt at 12:00 AM Cairo time asking about unvisited places.
- `49:5046` Move place to another day (sheet).
- Rule: places can be marked only for today and past days.

**Edit trip & memories** (section 10):
- `50:5124` Edit trip / raise budget (extra goes to fund). Start date can't be changed after the trip starts; changes only affect future days.
- `50:5240` Lower budget → sheet "Which day should we reduce?" listing upcoming days with old → new day budget; budget can't go below what was spent.
- `50:5396` Memories / all folders (My Discoveries + trip folders), `50:5510` Trip folder (photos per day/place, Add photos).

**Get directions** (section 14), opened from "Get directions" on a trip place:
- `104:10612` Within city: From (My location) / To (place · Day), "3 ways to get there": **Metro (Recommended)**, Uber / Careem, Taxi, each as Route Option with time; explanation of why recommended; "Open in Google Maps".
- `104:10764` Between cities: **Flight (Recommended)**, Train, Sleeper train.
- `104:10910` Choose start point, `104:11044` Choose destination (My location / My hotel / Airport / Saved chips, distance list, "Search in a different city").
- Route detail screens: `105:10962` Metro step-by-step (walk → Line 1 → change at Nasser → Line 3 → walk, line colors, ticket tip, women-only cars note), `105:11115` Uber/Careem (Open Uber / Open Careem deep links), `105:11225` Taxi (big Arabic address card to show the driver + 3 steps), `105:11315` Flight, `105:11397` Train, `105:11483` Sleeper train.
- Error/empty states: `106:11241` GPS off (Turn on location / Choose a start point), `106:11341` No ways found, `106:11426` No internet, `106:11506` Can't load routes, `106:11592` Same start and destination.

### 6.8 Scan / Camera recognition (section 11)
- `66:5496` **Camera**: full-screen `CameraPreview` (camera package), scan frame corners, "Scan a landmark / Point at a landmark, statue or artifact", Gallery (`image_picker`), Recent (→ Recent scans), shutter "Tap to scan". Opens from the floating Scan FAB.
- `66:5552` **Identifying**: frozen photo, scanning animation, "Identifying landmark…", Cancel. (Photo is sent to the Gemini API.)
- `66:5604` **Not recognized**: tips list (fit landmark in frame, move closer, use daylight/flash), Try again, Search by name.
- **Result** (same layout as Place details plus a scan header "Recognized · 98% match" and a save card):
  - `67:5495` in your active trip: card "In your active trip · Cairo & Luxor Highlights · Day 1…" with **Add to trip memories** (primary) and "Save to My Discoveries instead".
  - `68:5644` not in a trip: card "Not in any of your trips / Save it to My Discoveries" with **Save to My Discoveries** and "Plan a trip with this place".
  - `68:5857` / `68:6045` choose-where-to-save sheets; `68:6239` / `68:6450` saved confirmation ("Saved to Day 1 memories · View", "Saved to My Discoveries · View").
  - `76:6279` tickets unavailable variant.
  - Sticky "Book tickets" button like Place details.
- `76:6167` **Recent scans**: filter chips (All / Saved to trips / Discoveries / Not saved), grouped by Today / Yesterday / Earlier, status badge per item; scans are kept 30 days.
- External: `78:6327` location link opens **Google Maps**; `78:6384` Book tickets opens **egymonuments.com** (open in browser / Custom Tab, not rebuilt in-app).

### 6.9 Hotels (section 12)
- `82:6389` **List**: "Find your stay / Hotels in Egypt", search bar + filter, city chips (All, Cairo, Giza, Luxor, Aswan, Hurghada, Sharm), "128 hotels found" + sort (Recommended / Top rated), Hotel Cards.
- `95:7997` **Search**: recent searches (Clear all), popular cities chips, recently viewed.
- `95:8162` **Filters** bottom sheet.
- `83:6546` **Hotel details**: photo gallery ("1 / 24 photos"), badges (5-star, Nile view), name, address, rating "4.7 (312 reviews) Excellent", About + Read more, Amenities (See all 32), Nearby landmarks with distance, **Ratings & reviews** (distribution bars 5 to 1, filter, review list, "Write a review"), sticky button "Book on Booking.com".
- `85:6694` **Write a review**: overall star rating with label ("Very good"), detail ratings (Cleanliness, Location, Staff, Value for money), "You travelled as" chips (Solo, Couple, Family, Friends, Business), Title, Review text with counter (500 max), Add photos (max 10), Post review.
- `85:6865` **Review posted** confirmation (Back to hotel / See my reviews).
- `86:6823` Booking.com page: external, open in browser with hotel + dates.

### 6.10 Profile (section 13)
- `87:6854` **Profile**: avatar, name, email, Edit Profile; menu list: My Trips, Memories, Saved, My Reviews, My Interests, Language toggle (EN | عربي), Notifications, Change Password, Privacy, Help Center, About ComeToEgy, Terms & Policies, Delete Account (red), Logout.
- `88:7041` Edit profile (photo, full name, email, phone, country, date of birth).
- `88:7142` Saved (tabs Places (6) / Hotels (2), city chips, cards).
- `88:7304` My reviews (stats: reviews, photos, helpful votes; filter All / Landmarks / Hotels; Edit / Delete).
- `88:7485` My interests (same Interest Tiles as onboarding, "Save interests").
- `88:7577` My Discoveries (scanned photos not in trips; sort Newest / By place / By city; "Scan a new place").
- `89:7600` Notification settings (toggles grouped Smart Trip / Community / Other).
- `89:7713` Change password (live rule checks: 8 chars, number, symbol).
- `89:7798` Privacy (toggles: show name on reviews, show country, public review photos, location access, camera access, keep scan history; Download my data).
- `89:7918` Help center (FAQ accordion, contact email, Tourist police hotline 126, version).
- `98:8379` Delete account bottom sheet (type DELETE to confirm, red button).
- `98:8519` Log out bottom sheet.

---

## 7. Global states and rules

- Every list/data screen needs **loading (shimmer skeleton)**, **empty**, **error with Try again**, and **offline** states, styled like the Directions error states (icon in subtle circle, title, body, primary action).
- Bottom sheets: bg/surface, radius xl top corners, drag handle, shadow lg, scrim.
- Prices are shown in EGP with thousands separators ("EGP 2,200"); the budget input accepts the user's currency and converts to EGP.
- Dates like "Thu, 12 Mar 2026"; trip day boundaries use **Cairo time (Africa/Cairo)**.
- Ratings show one decimal and compact counts ("48.2k").
- **RTL / Arabic**: all layouts must mirror correctly; use `EdgeInsetsDirectional`, `AlignmentDirectional` and start/end, not left/right. Strings via `flutter_localizations` + ARB files (`app_en.arb`, `app_ar.arb`); the Profile language toggle switches `MaterialApp.locale`. Never hard-code UI text.
- Dark mode supported through the semantic tokens (`themeMode` in `MaterialApp`).
- Permissions: camera (Scan), location (directions, "Nearest to me"), notifications. Ask in context, show a friendly state when denied.

---

## 8. Backend and AI integration notes

- **Landmark recognition**: uses the **Gemini API** (multimodal, image + prompt), not a custom-trained model. Flow: capture/pick photo → compress → send to Gemini with a prompt that asks for a structured JSON answer (landmark name, category, confidence, short overview, era, facts, timeline) restricted to Egyptian landmarks/artifacts → if confidence is low or no match, show "Not recognized" → else match the name to the landmark in our database to load rating, reviews, related places, ticket info and trip membership. Show the confidence as "Recognized · 98% match".
- **Smart Trip generation**: the team's own **machine-learning model** (served by the backend; not Gemini or any other AI API) builds the itinerary from days, ticket category, interests/places and budget; ticket prices come from the backend/egymonuments data. The plan's expected cost must be at most the user's budget. "Over budget" on Plan review is only a fallback (the user swaps in a pricier place or enters a manual price, or the budget is too small for any plan). Places without a price are flagged "Unavailable / Not in budget". Gemini is used only for Scan (landmark recognition).
- **Budget tracker logic**: per place, expected vs paid; difference (expected − paid) goes into the trip **Fund** (positive = saved, negative = over plan). Spent, Left, Day x of y computed from paid amounts. Only one active trip at a time.
- **Currency**: convert from user currency to EGP with a daily exchange rate from the backend.
- **External links**: Google Maps (location, directions), Uber and Careem apps (deep link with destination, fall back to store/web), egymonuments.com (attraction tickets), Booking.com (hotel booking). Open with `url_launcher` (external application for Maps/Uber/Careem, in-app browser view for web pages).
- **Community data**: landmarks and hotels have ratings, reviews (with photos, helpful votes) and user photos stored in our backend.
- **Translation** (project goal: real-time voice and text translation, plus an Arabic offline translation pack mentioned in Notifications) has no dedicated screen in the current design; ask before designing one.
- Never put API keys in source control.

---

## 9. How to work in this repo (instructions for Claude Code)

1. Read `pubspec.yaml`, `main.dart`, `routes_manager.dart`, `theme_manager.dart` and `colors.dart` first, and extend what exists instead of replacing it.
2. Build the tokens (colors, text styles, spacing, radius, shadows) and the shared widgets first, then screens section by section in the order above.
3. Match Figma spacing, sizes, radii and colors exactly using the tokens; do not use default Material colors.
4. Keep screens small: a screen widget per route in `features/<feature>/`, its pieces in `features/<feature>/widgets/`, its state in a provider in `providers/`, and data calls in `api/api_services.dart` with models in `api/models/`.
5. Use the sample data in this file only as mock data until the API is ready.
6. Run `flutter analyze` after changes and keep it clean.
7. When a screen or state isn't described here, check the Figma frame first; if it doesn't exist, ask instead of inventing.
