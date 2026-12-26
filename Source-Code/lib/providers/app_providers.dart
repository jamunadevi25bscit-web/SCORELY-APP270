import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/services/local_storage_service.dart';
import '../features/profile/models/user_profile.dart';

/// Overridden in `main()` with the initialized [SharedPreferences] instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden.');
});

/// Provides offline-first local storage access across the app.
final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorageService(prefs);
});

/// Controls the active [ThemeMode] (system, light, or dark).
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final storage = ref.watch(localStorageServiceProvider);
    final saved = storage.getThemeMode();
    return switch (saved) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final storage = ref.read(localStorageServiceProvider);
    await storage.setThemeMode(mode.name);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

/// Persists recent traditional-game search queries locally (max 8 entries).
class RecentSearchesNotifier extends Notifier<List<String>> {
  static const int _maxEntries = 8;

  @override
  List<String> build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.loadRecentSearches();
  }

  Future<void> add(String rawQuery) async {
    final query = rawQuery.trim();
    if (query.isEmpty) return;

    final updated = <String>[
      query,
      ...state.where((item) => item.toLowerCase() != query.toLowerCase()),
    ].take(_maxEntries).toList(growable: false);

    state = updated;
    await ref.read(localStorageServiceProvider).saveRecentSearches(updated);
  }

  Future<void> remove(String query) async {
    final updated = state
        .where((item) => item.toLowerCase() != query.toLowerCase())
        .toList(growable: false);
    state = updated;
    await ref.read(localStorageServiceProvider).saveRecentSearches(updated);
  }

  Future<void> clear() async {
    state = const [];
    await ref.read(localStorageServiceProvider).saveRecentSearches(const []);
  }
}

final recentSearchesProvider =
    NotifierProvider<RecentSearchesNotifier, List<String>>(
  RecentSearchesNotifier.new,
);

/// Persists favourite traditional game IDs locally using [SharedPreferences].
class FavouriteGamesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    final storage = ref.watch(localStorageServiceProvider);
    return Set<String>.unmodifiable(storage.loadFavouriteGameIds());
  }

  /// Toggles [gameId] in favourites and returns `true` if it is now saved.
  Future<bool> toggle(String gameId) async {
    final updated = Set<String>.from(state);
    final added = updated.add(gameId);
    if (!added) {
      updated.remove(gameId);
    }
    state = Set<String>.unmodifiable(updated);
    await ref
        .read(localStorageServiceProvider)
        .saveFavouriteGameIds(updated.toList(growable: false));
    return added;
  }

  bool isFavourite(String gameId) => state.contains(gameId);

  Future<void> clear() async {
    state = const <String>{};
    await ref
        .read(localStorageServiceProvider)
        .saveFavouriteGameIds(const <String>[]);
  }
}

final favouriteGamesProvider =
    NotifierProvider<FavouriteGamesNotifier, Set<String>>(
  FavouriteGamesNotifier.new,
);

/// Persists the player's highest Traditional Games Quiz score offline.
class BestQuizScoreNotifier extends Notifier<int> {
  @override
  int build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.getBestQuizScore();
  }

  /// Updates the saved high score if [score] exceeds the current best.
  Future<bool> recordScore(int score) async {
    if (score <= state) return false;
    state = score;
    await ref.read(localStorageServiceProvider).setBestQuizScore(score);
    return true;
  }

  Future<void> reset() async {
    state = 0;
    await ref.read(localStorageServiceProvider).setBestQuizScore(0);
  }
}

final bestQuizScoreProvider =
    NotifierProvider<BestQuizScoreNotifier, int>(
  BestQuizScoreNotifier.new,
);

/// Persists the player's editable profile display name locally.
class UserNameNotifier extends Notifier<String> {
  @override
  String build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.getUserName();
  }

  Future<void> setName(String rawName) async {
    final cleaned = rawName.trim();
    if (cleaned.isEmpty) return;
    state = cleaned;
    await ref.read(localStorageServiceProvider).setUserName(cleaned);
  }
}

final userNameProvider = NotifierProvider<UserNameNotifier, String>(
  UserNameNotifier.new,
);

/// Persists full user profile information (name, region, bio) locally.
class UserProfileNotifier extends Notifier<UserProfile> {
  @override
  UserProfile build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.loadUserProfile();
  }

  Future<void> updateProfile({
    required String name,
    required String region,
    required String bio,
  }) async {
    final updated = state.copyWith(
      name: name.trim().isNotEmpty ? name.trim() : state.name,
      region: region.trim().isNotEmpty ? region.trim() : state.region,
      bio: bio.trim().isNotEmpty ? bio.trim() : state.bio,
    );
    state = updated;
    await ref.read(localStorageServiceProvider).saveUserProfile(updated);
    ref.invalidate(userNameProvider);
  }
}

final userProfileProvider = NotifierProvider<UserProfileNotifier, UserProfile>(
  UserProfileNotifier.new,
);

/// Persists completed Traditional Games Quiz attempts (newest first, max 10).
class QuizHistoryNotifier extends Notifier<List<QuizAttemptRecord>> {
  static const int _maxEntries = 10;

  @override
  List<QuizAttemptRecord> build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.loadQuizHistory();
  }

  Future<void> recordAttempt(QuizAttemptRecord attempt) async {
    final updated = <QuizAttemptRecord>[attempt, ...state]
        .take(_maxEntries)
        .toList(growable: false);
    state = List<QuizAttemptRecord>.unmodifiable(updated);
    await ref.read(localStorageServiceProvider).saveQuizHistory(updated);
  }

  Future<void> clear() async {
    state = const [];
    await ref.read(localStorageServiceProvider).saveQuizHistory(const []);
  }
}

final quizHistoryProvider =
    NotifierProvider<QuizHistoryNotifier, List<QuizAttemptRecord>>(
  QuizHistoryNotifier.new,
);
