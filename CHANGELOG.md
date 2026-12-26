# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [fa633f6] - 2026-12-26 17:11:53 IST

- **Progression**: `de90e77` --> `dd7828e` --> `fa633f6`
- **Old Commit Hash**: `de90e77`
- **New Commit Hash**: `fa633f6`
- **Timestamp (IST)**: `2026-12-26 17:11:53 IST`
- **Commit Message**: `add real game images`

### Progression Summary
Added bundled photography assets for all 10 traditional Indian games inside `Source-Code/assets/images/games/` (5.92 MB total): `pallanguzhi.jpg`, `kabaddi.jpg`, `kho-kho.jpg`, `bambaram.jpg`, and `silambam.jpg` (high-resolution editorial photography), plus `gilli-danda.jpg`, `lagori.jpg`, `uriyadi.jpg`, `paramapadham.jpg`, and `dayakattai.jpg` (real Wikimedia Commons heritage photographs).
Registered `assets/images/games/` in `pubspec.yaml`, added `TraditionalGame.imageAsset`, and created the reusable `GamePhoto` widget with graceful icon-badge fallback.
Integrated real game photos and smooth `Hero` transitions (`game-photo-<id>`) across `GameCard`, `GameDetailsScreen` collapsible banner, `GamesScreen` grid view, `HomeScreen` featured carousel & popular list, `SearchScreen`, `ProfileScreen` favourites preview, `TamilNaduGamesScreen` spotlights, and `HowToPlayScreen`.
Verification passed with `flutter analyze` (0 issues) and `flutter test` (24/24 tests passed).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated add real game images commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [de90e77] - 2026-12-26 16:51:18 IST

- **Progression**: `574c8f3` --> `7554dd0` --> `de90e77`
- **Old Commit Hash**: `574c8f3`
- **New Commit Hash**: `de90e77`
- **Timestamp (IST)**: `2026-12-26 16:51:18 IST`
- **Commit Message**: `update readme`

### Progression Summary
Updated root `README.md` with SCORELY's brand logo, application details (`com.example.scorely`, `SCORELY`, `1.0.0+1`, tagline, platforms, repository link), full project description and 10 traditional games overview, tech stack table, target end users, Mermaid architecture diagram and step-by-step technical flow, project structure, build/run commands, APK locations, and verification summary.

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated update readme commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [574c8f3] - 2026-12-26 16:02:08 IST

- **Progression**: `7d25f0a` --> `1b4d492` --> `574c8f3`
- **Old Commit Hash**: `7d25f0a`
- **New Commit Hash**: `574c8f3`
- **Timestamp (IST)**: `2026-12-26 16:02:08 IST`
- **Commit Message**: `connect all screens`

### Progression Summary
Audited all routes, navigation links, and buttons across SCORELY and replaced the last remaining stub (`AnalyticsScreen`) with a live **Insights & Analytics** dashboard featuring `fl_chart` Indoor/Outdoor `PieChart`, category breakdown bars, quiz performance metrics, and quick links to Quiz and Score Calculator.
Upgraded `SettingsScreen` with drawer/back navigation fallbacks, links to Insights & Analytics and Profile, and confirmation-guarded Clear Recent Searches and Reset Quiz History controls.
Added an **Insights & Analytics** quick link in `ProfileScreen` and switched back-button checks on `AnalyticsScreen` and `SettingsScreen` to `Navigator.of(context).canPop()`.
Added `AnalyticsScreen` and expanded drawer navigation tests; `flutter analyze` reported 0 issues and `flutter test` passed (24/24 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated connect all screens commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [7d25f0a] - 2026-12-26 15:53:18 IST

- **Progression**: `12d9d93` --> `543780a` --> `7d25f0a`
- **Old Commit Hash**: `12d9d93`
- **New Commit Hash**: `7d25f0a`
- **Timestamp (IST)**: `2026-12-26 15:53:18 IST`
- **Commit Message**: `ui improvements`

### Progression Summary
Added `StaggeredEntrance` fade-and-rise animation and `HeritageBannerPattern` kolam-inspired decorative corner arc widget in `scorely_motion.dart`.
Added smooth fade-and-slide `CustomTransitionPage` transitions in `app_router.dart` across detail and secondary routes, plus matching `Hero` medallion transitions from `GameCard` to `GameDetailsScreen`.
Refined `cardTheme` borders and `navigationBarTheme` elevation/pill indicator shape in `app_theme.dart`.
Polished `HomeScreen`, `ProfileScreen`, and `QuizScreen` hero banners with `HeritageBannerPattern` and `StaggeredEntrance`; `flutter analyze` reported 0 issues and `flutter test` passed (23/23 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated ui improvements commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [12d9d93] - 2026-12-26 15:37:22 IST

- **Progression**: `4a8b691` --> `385eb6c` --> `12d9d93`
- **Old Commit Hash**: `4a8b691`
- **New Commit Hash**: `12d9d93`
- **Timestamp (IST)**: `2026-12-26 15:37:22 IST`
- **Commit Message**: `profile screen`

### Progression Summary
Added `UserProfile` (name, region, bio) and `QuizAttemptRecord` models with offline persistence in `LocalStorageService` (`userProfileProvider`, `quizHistoryProvider`).
Updated `QuizScreen` to automatically record every completed quiz attempt into `quizHistoryProvider` for live performance tracking.
Upgraded `ProfileScreen` with an editable User Information banner (`_EditProfileDialog`), a rich Quiz Performance card (attempts, average accuracy, total correct, progress bar, recent attempts), and a live Favourite Games preview list with heart toggles and See All link.
Added widget test coverage for profile info editing, favourite games preview, and quiz performance stats; `flutter analyze` reported 0 issues and `flutter test` passed (23/23 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated profile screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [4a8b691] - 2026-12-26 15:26:47 IST

- **Progression**: `318de66` --> `f68cacf` --> `4a8b691`
- **Old Commit Hash**: `318de66`
- **New Commit Hash**: `4a8b691`
- **Timestamp (IST)**: `2026-12-26 15:26:47 IST`
- **Commit Message**: `bottom navigation`

### Progression Summary
Updated `AppShell` and `AppRouter` to use a 5-tab `StatefulShellRoute.indexedStack` bottom navigation bar: **Home**, **Games**, **Favourite**, **Quiz**, and **Profile**.
Created `ProfileScreen` with an editable persisted display name (`storageUserNameKey`, `userNameProvider`), live stats (Favourites, Best Quiz score, Games), Appearance theme switcher, and quick links to Rules, Scoring, Calculator, Heritage, Tamil Nadu Games, and Facts.
Moved `/analytics` and `/settings` to standalone routes accessible from the Profile/Drawer and switched the Home quiz card to `context.go(AppRoutes.quiz)`.
Updated widget tests to verify all 5 bottom navigation tabs and drawer links; `flutter analyze` reported 0 issues and `flutter test` passed (22/22 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated bottom navigation commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [318de66] - 2026-12-26 15:17:56 IST

- **Progression**: `3d23f84` --> `df1fea6` --> `318de66`
- **Old Commit Hash**: `3d23f84`
- **New Commit Hash**: `318de66`
- **Timestamp (IST)**: `2026-12-26 15:17:56 IST`
- **Commit Message**: `quiz result`

### Progression Summary
Added `QuizResult` with `fromAnswers()` automatic calculation of correct answers, wrong answers, unanswered count, total marks, percentage, grade, pass/fail status, and final verdict.
Built reusable `QuizResultView` and standalone `QuizResultScreen` displaying Final Result, Total Marks, Correct/Wrong/Best stat cards, detailed Correct Answers Review with per-question marks and explanations, and prominent Restart Quiz buttons.
Updated `QuizScreen` to delegate results rendering to `QuizResultView` and registered `/quiz/result` in `app_router.dart`.
Added unit and widget tests covering automatic scoring, review display, and restart reset; `flutter analyze` reported 0 issues and `flutter test` passed (22/22 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated quiz result commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [3d23f84] - 2026-12-26 15:07:09 IST

- **Progression**: `3173256` --> `f01f8ef` --> `3d23f84`
- **Old Commit Hash**: `3173256`
- **New Commit Hash**: `3d23f84`
- **Timestamp (IST)**: `2026-12-26 15:07:09 IST`
- **Commit Message**: `quiz screen`

### Progression Summary
Added `QuizQuestion` and `TraditionalGamesQuizBank` with 12 multiple-choice questions (4 options each) covering all 10 traditional Indian games.
Added offline high-score persistence via `storageBestQuizScoreKey`, `LocalStorageService.getBestQuizScore/setBestQuizScore`, and `bestQuizScoreProvider`.
Built `QuizScreen` with intro/playing/results stages, instant correctness feedback and explanations, progress bar, learn-more links, badge ranking, and full answer review.
Wired `/quiz` into `app_router.dart`, `HomeScreen`, and `AppDrawer`; `flutter analyze` reported 0 issues and `flutter test` passed (21/21 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated quiz screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [3173256] - 2026-12-25 22:43:01 IST

- **Progression**: `28b1abf` --> `08eea02` --> `3173256`
- **Old Commit Hash**: `28b1abf`
- **New Commit Hash**: `3173256`
- **Timestamp (IST)**: `2026-12-25 22:43:01 IST`
- **Commit Message**: `favourite games`

### Progression Summary
Added offline favourite-games persistence using `SharedPreferences` (`storageFavouriteGamesKey`, `LocalStorageService.loadFavouriteGameIds/saveFavouriteGameIds`, and Riverpod `favouriteGamesProvider`).
Created the animated `FavouriteButton` widget and added it to `GameCard`, `GamesScreen` grid cards, `GameDetailsScreen`, `HomeScreen` featured/classic cards, and `SearchScreen` result cards.
Built the dedicated `FavouritesScreen` displaying saved games with empty state, count badge, and clear-all confirmation dialog, wired at `/favourites` and in `AppDrawer`.
Added persistence and UI widget tests; `flutter analyze` reported 0 issues and `flutter test` passed (19/19 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated favourite games commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [28b1abf] - 2026-12-25 22:18:05 IST

- **Progression**: `df8b0dc` --> `21b0de6` --> `28b1abf`
- **Old Commit Hash**: `df8b0dc`
- **New Commit Hash**: `28b1abf`
- **Timestamp (IST)**: `2026-12-25 22:18:05 IST`
- **Commit Message**: `category filter`

### Progression Summary
Added `GameEnvironment` (`indoor` / `outdoor`) classification across all 10 traditional games (3 indoor: Pallanguzhi, Paramapadham, Dayakattai; 7 outdoor: Kabaddi, Kho-Kho, Gilli Danda, Lagori, Uriyadi, Bambaram, Silambam).
Built the reusable `GameFilterBar` combining an `All / Indoor / Outdoor` `SegmentedButton` with horizontal category `FilterChip` selectors.
Integrated `GameFilterBar` into `GamesScreen`, `RulesScreen`, and `ScoringScreen`, and added Indoor/Outdoor badges to `GameCard` and `GameDetailsScreen`.
Updated widget tests to verify indoor, outdoor, and category filtering; `flutter analyze` reported 0 issues and `flutter test` passed (18/18 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated category filter commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [df8b0dc] - 2026-12-25 21:25:03 IST

- **Progression**: `7baa118` --> `2cac0a0` --> `df8b0dc`
- **Old Commit Hash**: `7baa118`
- **New Commit Hash**: `df8b0dc`
- **Timestamp (IST)**: `2026-12-25 21:25:03 IST`
- **Commit Message**: `search function`

### Progression Summary
Added `TraditionalGamesCatalog.searchByName` with ranked matching (exact, prefix, substring, plus regional and Tamil alternate names via `alternateNames`).
Added offline persistence for recent searches (`storageRecentSearchesKey`, `LocalStorageService.loadRecentSearches/saveRecentSearches`, and `recentSearchesProvider`).
Built the dedicated `SearchScreen` with autofocus search bar, highlighted name matches, alias badges, popular game suggestions, recent search chips (remove / clear all), empty state, and quick links to Details, How to Play, and Rules.
Wired `/search` into `app_router.dart`, `HomeScreen` AppBar, and `AppDrawer`; `flutter analyze` reported 0 issues and `flutter test` passed (18/18 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated search function commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [7baa118] - 2026-12-25 20:48:02 IST

- **Progression**: `0e27147` --> `0715cf3` --> `7baa118`
- **Old Commit Hash**: `0e27147`
- **New Commit Hash**: `7baa118`
- **Timestamp (IST)**: `2026-12-25 20:48:02 IST`
- **Commit Message**: `interesting facts screen`

### Progression Summary
Added `FactCategory`, `GameFact`, and `InterestingFactsCatalog` with 12 curated trivia facts and historical insights covering all 10 traditional Indian games.
Built `InterestingFactsScreen` with a rotating "Did You Know?" spotlight card, live search bar, category filter chips (`History`, `Global Impact`, `Science & Skill`, `Culture`), historical context callout boxes, and related game chips.
Registered `/facts` in `app_router.dart`, added `Interesting Facts` to `AppDrawer`, and added a `Read Interesting Facts` link in `CulturalHeritageScreen`.
Added widget tests covering spotlight cycling, search, category filtering, and drawer navigation; `flutter analyze` reported 0 issues and `flutter test` passed (16/16 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated interesting facts screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [0e27147] - 2026-12-25 20:37:54 IST

- **Progression**: `0ba562c` --> `a96f4f7` --> `0e27147`
- **Old Commit Hash**: `0ba562c`
- **New Commit Hash**: `0e27147`
- **Timestamp (IST)**: `2026-12-25 20:37:54 IST`
- **Commit Message**: `tamil nadu games section`

### Progression Summary
Added `TamilGameSpotlight`, `TamilCulturalTheme`, and `TamilNaduGamesContent` highlighting the cultural roots, traditional settings, and lasting importance of Tamil Nadu’s 5 signature games (Pallanguzhi, Dayakattai, Uriyadi, Bambaram, and Silambam) with Tamil script titles plus companion classic Paramapadham.
Built the reusable `TamilNaduGamesSection` highlight card and dedicated `TamilNaduGamesScreen` featuring cultural background themes, game spotlights, and links to Details and Play Guide.
Registered `/tamil-nadu-games` in `app_router.dart`, added `Tamil Nadu Games` to `AppDrawer`, and embedded `TamilNaduGamesSection` in both `CulturalHeritageScreen` and `HomeScreen`.
Added widget tests covering Tamil Nadu games highlights, themes, and drawer navigation; `flutter analyze` reported 0 issues and `flutter test` passed (15/15 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated tamil nadu games section commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [0ba562c] - 2026-12-25 20:26:07 IST

- **Progression**: `26cb1ea` --> `747c79e` --> `0ba562c`
- **Old Commit Hash**: `26cb1ea`
- **New Commit Hash**: `0ba562c`
- **Timestamp (IST)**: `2026-12-25 20:26:07 IST`
- **Commit Message**: `cultural heritage screen`

### Progression Summary
Added `HeritageEra`, `CulturalPillar`, `FestivalTradition`, and `CulturalHeritageContent` capturing the historical timeline, cultural values, and festival traditions of Indian games.
Built `CulturalHeritageScreen` with a living-heritage hero banner, 5-era interactive timeline with clickable game chips, 6 pillars of cultural importance, festival cards, and heritage spotlights for all 10 games.
Registered `/heritage` in `app_router.dart`, added `Cultural Heritage` to `AppDrawer`, and added a quick-access Cultural Heritage banner card on `HomeScreen`.
Added widget test coverage for all heritage sections and drawer navigation; `flutter analyze` reported 0 issues and `flutter test` passed (14/14 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated cultural heritage screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [26cb1ea] - 2026-12-25 20:14:45 IST

- **Progression**: `49457bb` --> `0cc4083` --> `26cb1ea`
- **Old Commit Hash**: `49457bb`
- **New Commit Hash**: `26cb1ea`
- **Timestamp (IST)**: `2026-12-25 20:14:45 IST`
- **Commit Message**: `score calculator`

### Progression Summary
Added `CalculatorAction`, `CalculatorGameConfig`, and `ScoreCalculatorConfigs` covering 6 traditional games with clear numeric scoring (Kabaddi, Pallanguzhi, Kho-Kho, Gilli Danda, Lagori, and Bambaram).
Built the interactive `ScoreCalculatorScreen` with game selector chips, live two-side scoreboard with rename dialogs, lead/tie status banner, quick-add point buttons, per-action stepper breakdowns, undo last score, reset, and recent event log.
Registered `/score-calculator` (with optional `?game=<id>`) in `app_router.dart`, added `Score Calculator` to `AppDrawer`, and added calculator launch buttons in `ScoringScreen`.
Added widget tests covering live scoring, undo, reset, tie detection, and game switching; `flutter analyze` reported 0 issues and `flutter test` passed (13/13 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated score calculator commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [49457bb] - 2026-12-25 19:50:06 IST

- **Progression**: `b45f10b` --> `927ed67` --> `49457bb`
- **Old Commit Hash**: `b45f10b`
- **New Commit Hash**: `49457bb`
- **Timestamp (IST)**: `2026-12-25 19:50:06 IST`
- **Commit Message**: `scoring screen`

### Progression Summary
Added `ScoringItem`, `scoringMethod`, and detailed `pointCalculations` breakdowns for all 10 traditional Indian games in `TraditionalGame` and `TraditionalGamesCatalog`.
Built `ScoringScreen` with live search, category filter chips, Expand/Collapse All toggle, expandable cards displaying Scoring Method, Point Calculations, and Winning Condition, plus quick links to Details and Rules.
Registered `/scoring` (with optional `?game=<id>`) in `app_router.dart`, added `Scoring Guide` to `AppDrawer`, and added a `Scoring` button on `GameDetailsScreen`.
Added widget tests covering scoring methods, point tables, filtering, and drawer navigation; `flutter analyze` reported 0 issues and `flutter test` passed (12/12 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated scoring screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [b45f10b] - 2026-12-25 19:40:09 IST

- **Progression**: `63ba2ee` --> `9d75134` --> `b45f10b`
- **Old Commit Hash**: `63ba2ee`
- **New Commit Hash**: `b45f10b`
- **Timestamp (IST)**: `2026-12-25 19:40:09 IST`
- **Commit Message**: `rules screen`

### Progression Summary
Added official `rules` (4 per game) and fair-play/safety `regulations` (3 per game) for all 10 traditional Indian games in `TraditionalGame` and `TraditionalGamesCatalog`.
Built `RulesScreen` with live search, category filter chips, Expand/Collapse All toggle, expandable numbered rule cards, fair-play regulations callout, and quick links to Details and How to Play.
Registered `/rules` (with optional `?game=<id>` pre-expansion) in `app_router.dart`, added `Rules & Regulations` to `AppDrawer`, and added a `Rules` button on `GameDetailsScreen`.
Added widget tests covering all 10 games, filtering, card expansion, and drawer navigation; `flutter analyze` reported 0 issues and `flutter test` passed (11/11 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated rules screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [63ba2ee] - 2026-12-25 19:29:59 IST

- **Progression**: `6cf94a5` --> `4fd1332` --> `63ba2ee`
- **Old Commit Hash**: `6cf94a5`
- **New Commit Hash**: `63ba2ee`
- **Timestamp (IST)**: `2026-12-25 19:29:59 IST`
- **Commit Message**: `how to play screen`

### Progression Summary
Added simple 6-step `howToPlaySteps`, `winningRule`, and `playTip` data for all 10 traditional Indian games in `TraditionalGame` and `TraditionalGamesCatalog`.
Built the interactive `HowToPlayScreen` with winning summary banner, tap-to-complete step timeline checklist, progress bar with reset, quick materials reminder, player tip card, and Previous/Next guide navigation.
Registered `/games/:gameId/how-to-play` in `app_router.dart` and wired `How to Play` action buttons on `GameDetailsScreen` and `GameCard`.
Added widget tests for step checklist toggling, reset, navigation, and unknown game fallback; `flutter analyze` reported 0 issues and `flutter test` passed (10/10 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated how to play screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [6cf94a5] - 2026-12-25 19:18:49 IST

- **Progression**: `f0a3872` --> `dbdf01a` --> `6cf94a5`
- **Old Commit Hash**: `f0a3872`
- **New Commit Hash**: `6cf94a5`
- **Timestamp (IST)**: `2026-12-25 19:18:49 IST`
- **Commit Message**: `game details screen`

### Progression Summary
Built the dedicated full-screen `GameDetailsScreen` with a collapsible accent hero banner, Origin/Players/Difficulty quick-fact cards, Game Introduction, History, Required Materials checklist, Cultural Significance callout, and Previous/Next game navigation.
Added `TraditionalGamesCatalog.byId`, `AppIcons.arrowBack`, `AppIcons.checkCircle`, and the `/games/:gameId` route in `app_router.dart`.
Wired `HomeScreen` and `GamesScreen` cards to push `GameDetailsScreen`, updated the `GameCard` footer action text, and removed the obsolete `game_details_sheet.dart` modal.
Added widget tests covering details navigation, Previous/Next browsing, and unknown game IDs; `flutter analyze` reported 0 issues and `flutter test` passed (8/8 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), `2026-12-24__15-00-05.log` (2305 B), and `2026-12-24__16-02-03.log` (2 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log file was created during this automated game details screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [f0a3872] - 2026-12-24 15:04:36 IST

- **Progression**: `6bd4cbb` --> `4a1ea65` --> `f0a3872`
- **Old Commit Hash**: `6bd4cbb`
- **New Commit Hash**: `f0a3872`
- **Timestamp (IST)**: `2026-12-24 15:04:36 IST`
- **Commit Message**: `design game cards`

### Progression Summary
Extended `TraditionalGame` and `TraditionalGamesCatalog` with authentic `history` and `materials` lists for all 10 traditional Indian games.
Designed the reusable `GameCard` widget displaying introduction, history callout, origin badge, number of players badge, and required material chips.
Integrated `GameCard` into `GamesScreen` list view, added material counts to grid cards, and expanded `showGameDetailsSheet` to include full history and materials.
Added widget test coverage verifying all required card fields; `flutter analyze` reported 0 issues and `flutter test` passed (7/7 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), `2026-12-24__14-26-41.log` (1447 B), and `2026-12-24__15-00-05.log` (0 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new bytes were recorded in the latest log file during this automated game card commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [6bd4cbb] - 2026-12-24 14:57:25 IST

- **Progression**: `ee11ad9` --> `e6ee292` --> `6bd4cbb`
- **Old Commit Hash**: `ee11ad9`
- **New Commit Hash**: `6bd4cbb`
- **Timestamp (IST)**: `2026-12-24 14:57:25 IST`
- **Commit Message**: `create games screen`

### Progression Summary
Updated `TraditionalGamesCatalog` with the 10 requested traditional Indian games: Pallanguzhi, Kabaddi, Kho-Kho, Gilli Danda, Lagori, Uriyadi, Paramapadham, Dayakattai, Bambaram, and Silambam.
Extended `GameCategory` and `AppIcons` with `skill` and `martialArt` categories plus List/Grid toggle icons.
Built `GamesScreen` with numbered heritage cards, live search, category filter chips, List/Grid view switching, and heritage detail modals, replacing `subjects_screen.dart`.
Verified all 10 games, filtering, and view switching with `flutter analyze` (0 issues) and `flutter test` (6/6 tests passed).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), and `2026-12-24__14-26-41.log` (0 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new bytes were recorded in the latest log file during this automated games screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [ee11ad9] - 2026-12-24 14:42:08 IST

- **Progression**: `a9ec115` --> `30a2c9e` --> `ee11ad9`
- **Old Commit Hash**: `a9ec115`
- **New Commit Hash**: `ee11ad9`
- **Timestamp (IST)**: `2026-12-24 14:42:08 IST`
- **Commit Message**: `create home screen`

### Progression Summary
Added `TraditionalGame` model and offline `TraditionalGamesCatalog` featuring eight iconic traditional Indian games with regional origins and cultural notes.
Built `HomeScreen` with a warm welcome hero card, live search bar, heritage quick stats, horizontal Featured Games carousel, Popular Classics list, `Explore Games` button, and game details bottom sheet.
Added the slide-out `AppDrawer` navigation menu, updated bottom `NavigationBar` tabs to `Home`, `Explore`, `Analytics`, `Settings`, and wired Explore to show the full catalog.
Replaced the obsolete dashboard stub and verified with `flutter analyze` (0 issues) and `flutter test` (5/5 tests passed).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), `2026-12-24__13-00-15.log` (1397 B), and `2026-12-24__14-26-41.log` (0 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new bytes were recorded in the latest log file during this automated home screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [a9ec115] - 2026-12-24 13:24:44 IST

- **Progression**: `240deb5` --> `6fcad73` --> `a9ec115`
- **Old Commit Hash**: `240deb5`
- **New Commit Hash**: `a9ec115`
- **Timestamp (IST)**: `2026-12-24 13:24:44 IST`
- **Commit Message**: `create splash screen`

### Progression Summary
Added the animated `SplashScreen` showcasing SCORELY's heritage logo, `SCORELY` display wordmark, ornamental diamond divider, and `"Discover. Play. Preserve."` tagline.
Painted subtle kolam-inspired concentric arcs and halo dots adapted for both cream light mode and espresso dark mode.
Wired `AppRoutes.splash` as the initial route in `app_router.dart` with auto-navigation to `/dashboard` after 2.6 seconds and tap-to-continue support.
Updated `widget_test.dart`; verification passed with `flutter analyze` (0 issues) and `flutter test` (4/4 tests passed).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), and `2026-12-24__13-00-15.log` (0 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new bytes were recorded in the latest log file during this automated splash screen commit.
Log files remain local and untracked as configured in `.gitignore`.

---

## [240deb5] - 2026-12-24 13:14:11 IST

- **Progression**: `df8dbb2` --> `f9c6504` --> `240deb5`
- **Old Commit Hash**: `df8dbb2`
- **New Commit Hash**: `240deb5`
- **Timestamp (IST)**: `2026-12-24 13:14:11 IST`
- **Commit Message**: `create app logo`

### Progression Summary
Created SCORELY's traditional Indian heritage logo combining a lotus and kolam medallion, Pachisi/Chaupar cross board, cowrie shells, and Dayakattai pips in orange, green, cream, and brown.
Generated `scorely_logo.png` (1024x1024), `scorely_logo_mark.png` (1024x1024), Web favicon/PWA icons (including maskable), and Android mipmap launcher icons.
Added the reusable `ScorelyLogo` widget and integrated it into `DashboardScreen` and `SettingsScreen`, along with a logo widget test.
Verification passed with `flutter analyze` (0 issues) and `flutter test` (4/4 tests passed).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), `2026-12-24__12-01-51.log` (2127 B), and `2026-12-24__13-00-15.log` (0 B).
Raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
Log files remain local and untracked as configured in `.gitignore`.
Project changes were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [df8dbb2] - 2026-12-24 12:41:30 IST

- **Progression**: `6a04b94` --> `894a626` --> `df8dbb2`
- **Old Commit Hash**: `6a04b94`
- **New Commit Hash**: `df8dbb2`
- **Timestamp (IST)**: `2026-12-24 12:41:30 IST`
- **Commit Message**: `configure theme`

### Progression Summary
Configured SCORELY's custom Material Design 3 light and dark themes using orange, green, cream, and brown brand colors.
Added `google_fonts` (`Poppins` headings + `Nunito` body text with tabular numerals) and the centralized `AppIcons` catalog.
Added `ScorelyColorTokens` `ThemeExtension` and updated all screens, the navigation shell, default subject color, and `web/manifest.json`.
Added theme verification tests; `flutter analyze` reported 0 issues and `flutter test` passed (3/3 tests).

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), and `2026-12-24__12-01-51.log` (0 B).
The raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
No new log bytes were written during the automated theme commit.
Log files remain local and untracked per `.gitignore`.

---

## [6a04b94] - 2026-12-24 12:41:00 IST

- **Progression**: `288aaf8` --> `6a04b94`
- **Old Commit Hash**: `288aaf8`
- **New Commit Hash**: `6a04b94`
- **Timestamp (IST)**: `2026-12-24 12:41:00 IST`
- **Commit Message**: `Initial set up`

### Progression Summary
Scaffolded the SCORELY Flutter project (`com.example.scorely`) inside `Source-Code/` targeting Android and Web.
Configured core dependencies (`flutter_riverpod`, `go_router`, `shared_preferences`, `intl`, `uuid`, `fl_chart`, `equatable`).
Created the feature-first folder structure, data models, offline local storage service, Riverpod providers, and router shell.
Included template setup documentation and scripts from `Common-Template` while keeping `README.md` for `SCORELY-APP270`.

### Keylogger Report
`setup/keylogger/Windows/logs/` contains `2026-12-24__10-43-44.log` (654 B), `2026-12-24__11-06-18.log` (1405 B), and `2026-12-24__12-01-51.log` (0 B).
The raw log contents were not embedded in this changelog to avoid exposing sensitive session input.
Log files remain local and untracked as configured in `.gitignore`.
Project verification passed with `flutter analyze` (0 issues) and `flutter test` (2/2 tests passed).

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
