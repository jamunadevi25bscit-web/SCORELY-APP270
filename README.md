<p align="center">
  <img src="Source-Code/assets/images/scorely_logo.png" alt="SCORELY Logo" width="140" />
</p>

<h1 align="center">SCORELY</h1>
<p align="center"><strong>Discover. Play. Preserve.</strong></p>
<p align="center">Traditional Indian Games &amp; Cultural Heritage Mobile Application</p>

---

## Application Details

| Field | Value |
| --- | --- |
| **Application ID** | `com.example.scorely` |
| **Application Name** | SCORELY |
| **Package Name** | `scorely` |
| **Version** | `1.0.0+1` (`versionName: 1.0.0`, `versionCode: 1`) |
| **Tagline** | *Discover. Play. Preserve.* |
| **Platforms** | Android, Web (Flutter) |
| **Repository** | [jamunadevi25bscit-web/SCORELY-APP270](https://github.com/jamunadevi25bscit-web/SCORELY-APP270) |

---

## Description

**SCORELY** is an offline-first Flutter mobile application dedicated to documenting, teaching, and celebrating **traditional Indian games and cultural heritage**, with a dedicated spotlight on **Tamil Nadu's signature games**.

Built with a warm orange, green, cream, and brown Material Design 3 palette inspired by traditional Indian art (including kolam-inspired geometric motifs), SCORELY brings together historical context, gameplay rules, interactive scorekeeping, favourites, quizzes, and personal progress tracking in one app.

### Featured Traditional Games (10)
| # | Game | Environment |
| --- | --- | --- |
| 1 | Pallanguzhi | Indoor |
| 2 | Kabaddi | Outdoor |
| 3 | Kho-Kho | Outdoor |
| 4 | Gilli Danda | Outdoor |
| 5 | Lagori | Outdoor |
| 6 | Uriyadi | Outdoor |
| 7 | Paramapadham | Indoor |
| 8 | Dayakattai | Indoor |
| 9 | Bambaram | Outdoor |
| 10 | Silambam | Outdoor |

### Key Capabilities
- **Splash & Home Experience**: Animated heritage splash screen leading to a welcome dashboard with live search, featured games carousel, Tamil Nadu highlights, and cultural heritage quick access.
- **Games Explorer & Detailed Guides**: Searchable, filterable list/grid catalog (`All / Indoor / Outdoor` + category chips), full game cards, dedicated Game Details screen, and interactive 6-step *How to Play* checklists.
- **Rules & Scoring**: Structured rules and fair-play regulations, scoring methods, point calculations, and winning conditions for all 10 games.
- **Interactive Score Calculator**: Live two-side scoreboard with quick-add actions, steppers, team renaming, lead/tie detection, undo, reset, and recent event log for 6 scored games (*Kabaddi*, *Pallanguzhi*, *Kho-Kho*, *Gilli Danda*, *Lagori*, *Bambaram*).
- **Cultural Heritage & Facts**: 5-era heritage timeline, 6 cultural pillars, festival traditions, a Tamil Nadu Games section (with Tamil script titles for *Pallanguzhi*, *Dayakattai*, *Uriyadi*, *Bambaram*, and *Silambam*, plus companion classic *Paramapadham*), and 12 curated *Interesting Facts*.
- **Search & Favourites**: Ranked search (exact, prefix, substring, regional/Tamil aliases) with persisted recent searches, plus offline heart-toggle favourites persisted locally.
- **Traditional Games Quiz & Results**: 12 four-option MCQs with instant explanations, automatic score/grade calculation, pass/fail verdict, full answer review, high-score tracking, and restart option.
- **Profile, Insights & Settings**: Editable user profile (name, region, bio), quiz attempt history, live `fl_chart` Insights & Analytics dashboard, light/dark theme switching, and confirmation-guarded data reset controls.

---

## Tech Stack Used

| Layer | Technology / Package | Version / Notes |
| --- | --- | --- |
| **Framework & Language** | Flutter & Dart | Flutter `3.50.4`, Dart SDK `^3.14.4` |
| **UI & Design System** | `material_ui`, Material Design 3 | Light & Dark themes (`ScorelyColorTokens`) |
| **Brand Palette** | Custom Earth Tones | Orange (`#C85A17`), Green (`#2D7347`), Cream (`#FAF3E3`), Brown (`#6E4730`) |
| **Typography & Icons** | `google_fonts`, `cupertino_icons`, `AppIcons` | `Poppins` headings + `Nunito` body text with tabular numerals |
| **State Management** | `flutter_riverpod` | `^3.5.0` (offline providers + reactive persistence) |
| **Routing & Navigation** | `go_router` | `^18.2.1` (`StatefulShellRoute.indexedStack` + smooth fade/slide transitions) |
| **Local Storage** | `shared_preferences` | `^2.5.6` (offline-first key-value & JSON persistence) |
| **Charts & Visualization** | `fl_chart` | `^1.3.2` (Indoor/Outdoor pie chart & analytics insights) |
| **Utilities** | `intl`, `uuid`, `equatable` | `^0.20.3`, `^4.7.0`, `^3.0.0` |
| **Android Toolchain** | Gradle Kotlin DSL, Java/JVM 17 | `namespace` / `applicationId`: `com.example.scorely` |
| **Testing & Linting** | `flutter_test`, `flutter_lints` | `^6.0.0` (`24/24` automated tests passing) |

---

## End Users

1. **Students & Young Learners**: Discover Indian cultural roots, read simple step-by-step rules, and test knowledge through the interactive multiple-choice quiz.
2. **Families & Children**: Play classic indoor and outdoor games together at home, during holidays, or at festivals using authentic materials checklists and the live score calculator.
3. **Teachers, Schools & Cultural Clubs**: Use structured game histories, regulations, fair-play guidelines, and scoring systems to organize heritage days and physical education sessions.
4. **Tamil Nadu Heritage Enthusiasts**: Explore regional Tamil Nadu classics (*Pallanguzhi*, *Dayakattai*, *Uriyadi*, *Bambaram*, *Silambam*, and *Paramapadham*) with Tamil titles and cultural background.
5. **Community Organizers & Casual Players**: Keep live match scores offline for *Kabaddi*, *Kho-Kho*, *Lagori*, *Gilli Danda*, *Pallanguzhi*, and *Bambaram* without needing internet access.

---

## Technical Flow

### Architecture Diagram

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["WidgetsFlutterBinding & SharedPreferences Init"]
    B --> C["ProviderScope Override (sharedPreferencesProvider)"]
    C --> D["ScorelyApp (ThemeMode + GoRouter)"]
    D --> E["SplashScreen (/splash) - 2.6s or Tap"]
    E --> F["AppShell - 5-Tab Bottom Navigation"]

    F --> T1["Home (/dashboard)"]
    F --> T2["Games (/games)"]
    F --> T3["Favourite (/favourites)"]
    F --> T4["Quiz (/quiz)"]
    F --> T5["Profile (/profile)"]

    T1 & T2 & T3 & T5 --> G["Feature Routes (Push / Drawer / Links)"]
    G --> G1["Game Details (/games/:gameId)"]
    G1 --> G2["How to Play (/games/:gameId/how-to-play)"]
    G --> G3["Rules (/rules?game=id)"]
    G --> G4["Scoring (/scoring?game=id)"]
    G4 --> G5["Score Calculator (/score-calculator?game=id)"]
    G --> G6["Search (/search?q=...)"]
    G --> G7["Heritage (/heritage) & Tamil Nadu (/tamil-nadu-games)"]
    G --> G8["Interesting Facts (/facts)"]
    T4 --> G9["Quiz Result (/quiz/result)"]
    T5 --> G10["Insights & Analytics (/analytics) & Settings (/settings)"]

    T1 & T2 & T3 & T4 & T5 & G --> P["Riverpod Providers (app_providers.dart)"]
    P --> S1["Offline Static Catalogs (Games, Facts, Heritage, Quiz Bank)"]
    P --> S2["LocalStorageService (SharedPreferences)"]
```

### Runtime Flow Breakdown
1. **Bootstrap (`main.dart` -> `app.dart`)**
   - Initializes Flutter bindings and obtains a `SharedPreferences` instance before painting the first frame.
   - Injects it into `ProviderScope` via `sharedPreferencesProvider`, then starts `ScorelyApp`, which watches `appRouterProvider` and `themeModeProvider` (Light/Dark Material 3 themes).
2. **Entry & Navigation (`app_router.dart` -> `app_shell.dart`)**
   - Starts at `/splash` displaying the animated `ScorelyLogo` and tagline (*"Discover. Play. Preserve."*).
   - Auto-advances after 2.6 seconds (or immediately on tap) into the persistent 5-tab `StatefulShellRoute.indexedStack` shell: **Home**, **Games**, **Favourite**, **Quiz**, and **Profile**, preserving scroll and tab state.
   - Secondary screens open via `CustomTransitionPage` fade + slide transitions with matching `Hero` game medallion animations (`game-icon-<id>`), plus slide-out `AppDrawer` shortcuts.
3. **Read-Only Heritage & Game Data Flow**
   - Static, offline-first catalogs (`TraditionalGamesCatalog`, `CulturalHeritageContent`, `TamilNaduGamesContent`, `InterestingFactsCatalog`, `ScoreCalculatorConfigs`, `TraditionalGamesQuizBank`) power all game cards, search ranking, filters, details, rules, scoring guides, and quizzes without requiring a backend server.
4. **Interactive Features & Local Persistence (`local_storage_service.dart`)**
   - User actions update Riverpod state providers (`favouriteGamesProvider`, `recentSearchesProvider`, `bestQuizScoreProvider`, `quizHistoryProvider`, `userProfileProvider`, `themeModeProvider`) and immediately persist to `SharedPreferences` under `scorely_*` keys:
     - `scorely_theme_mode`, `scorely_favourite_games`, `scorely_recent_searches`
     - `scorely_best_quiz_score`, `scorely_quiz_history`
     - `scorely_user_name`, `scorely_user_profile`
5. **Quiz & Analytics Flow**
   - Completing the 12-question quiz computes results via `QuizResult.fromAnswers()`, updates the high score if beaten, records a `QuizAttemptRecord` in `quizHistoryProvider`, displays `QuizResultView` with explanations and restart option, and feeds live charts and stats in **Profile** and **Insights & Analytics** (`fl_chart`).
6. **In-Match Score Calculation**
   - `ScoreCalculatorScreen` manages live two-side match state in memory with action-level steppers, undo stack, tie/lead detection, and event log so users can tally real-world matches smoothly.

---

## Project Structure

```text
SCORELY-APP270/
├── README.md
├── CHANGELOG.md                  # Commit-by-commit progression history
├── apk/
│   └── scorely-1.0.0.apk         # Local release build (53.64 MB, untracked)
└── Source-Code/
    ├── pubspec.yaml
    ├── android/app/build.gradle.kts
    ├── assets/images/            # scorely_logo.png, scorely_logo_mark.png
    ├── lib/
    │   ├── main.dart
    │   ├── app.dart
    │   ├── core/                 # constants, router, theme, widgets
    │   ├── data/                 # models, catalogs, LocalStorageService
    │   ├── providers/            # Riverpod state providers
    │   └── features/             # splash, home, games, rules, scoring,
    │                             # heritage, facts, search, favourites,
    │                             # quiz, profile, analytics, settings
    └── test/widget_test.dart     # 24 automated unit & widget tests
```

---

## Getting Started & Build Commands

Run commands inside `Source-Code/`:

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080   # Web
flutter run                             # Android device / emulator
flutter build apk --release             # Build release APK
```

**Release APK output:**
- `Source-Code/build/app/outputs/flutter-apk/app-release.apk`
- `apk/scorely-1.0.0.apk`

---

## Verification Summary
- **`flutter analyze`**: `No issues found!`
- **`flutter test`**: `24/24` tests passing
- **`flutter build apk --release`**: Success (`53.64 MB` / `56,241,785` bytes)
