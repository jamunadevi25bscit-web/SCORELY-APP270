import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../models/score_entry_model.dart';
import '../models/subject_model.dart';

/// Offline-first local persistence wrapper built on [SharedPreferences].
class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  String? getThemeMode() => _prefs.getString(AppConstants.storageThemeModeKey);

  Future<bool> setThemeMode(String mode) =>
      _prefs.setString(AppConstants.storageThemeModeKey, mode);

  double getGpaScale() =>
      _prefs.getDouble(AppConstants.storageGpaScaleKey) ??
      AppConstants.defaultGpaScale;

  Future<bool> setGpaScale(double scale) =>
      _prefs.setDouble(AppConstants.storageGpaScaleKey, scale);

  List<SubjectModel> loadSubjects() {
    final raw = _prefs.getString(AppConstants.storageSubjectsKey);
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => SubjectModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<bool> saveSubjects(List<SubjectModel> subjects) {
    final encoded = jsonEncode(subjects.map((e) => e.toJson()).toList());
    return _prefs.setString(AppConstants.storageSubjectsKey, encoded);
  }

  List<ScoreEntryModel> loadScores() {
    final raw = _prefs.getString(AppConstants.storageScoresKey);
    if (raw == null || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => ScoreEntryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<bool> saveScores(List<ScoreEntryModel> scores) {
    final encoded = jsonEncode(scores.map((e) => e.toJson()).toList());
    return _prefs.setString(AppConstants.storageScoresKey, encoded);
  }

  List<String> loadRecentSearches() =>
      List<String>.unmodifiable(
        _prefs.getStringList(AppConstants.storageRecentSearchesKey) ?? const [],
      );

  Future<bool> saveRecentSearches(List<String> searches) =>
      _prefs.setStringList(AppConstants.storageRecentSearchesKey, searches);

  List<String> loadFavouriteGameIds() => List<String>.unmodifiable(
        _prefs.getStringList(AppConstants.storageFavouriteGamesKey) ?? const [],
      );

  Future<bool> saveFavouriteGameIds(List<String> gameIds) =>
      _prefs.setStringList(AppConstants.storageFavouriteGamesKey, gameIds);

  int getBestQuizScore() =>
      _prefs.getInt(AppConstants.storageBestQuizScoreKey) ?? 0;

  Future<bool> setBestQuizScore(int score) =>
      _prefs.setInt(AppConstants.storageBestQuizScoreKey, score);

  String getUserName() =>
      _prefs.getString(AppConstants.storageUserNameKey) ?? 'SCORELY Explorer';

  Future<bool> setUserName(String name) =>
      _prefs.setString(AppConstants.storageUserNameKey, name);
}
