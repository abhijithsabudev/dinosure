import 'package:shared_preferences/shared_preferences.dart';

/// Local storage datasource using SharedPreferences
class LocalStorageDatasource {
  static const String _highScoreKey = 'high_score';
  static const String _gamesPlayedKey = 'games_played';
  static const String _totalDistanceKey = 'total_distance';

  SharedPreferences? _prefs;

  /// Initialize the datasource
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get _prefsInstance {
    if (_prefs == null) {
      throw StateError(
          'LocalStorageDatasource not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // High Score operations
  Future<double> getHighScore() async {
    return _prefsInstance.getDouble(_highScoreKey) ?? 0.0;
  }

  Future<void> setHighScore(double score) async {
    await _prefsInstance.setDouble(_highScoreKey, score);
  }

  // Games Played operations
  Future<int> getGamesPlayed() async {
    return _prefsInstance.getInt(_gamesPlayedKey) ?? 0;
  }

  Future<void> incrementGamesPlayed() async {
    final current = await getGamesPlayed();
    await _prefsInstance.setInt(_gamesPlayedKey, current + 1);
  }

  // Total Distance operations
  Future<double> getTotalDistance() async {
    return _prefsInstance.getDouble(_totalDistanceKey) ?? 0.0;
  }

  Future<void> addDistance(double distance) async {
    final current = await getTotalDistance();
    await _prefsInstance.setDouble(_totalDistanceKey, current + distance);
  }

  // Clear all
  Future<void> clearAll() async {
    await _prefsInstance.clear();
  }
}
