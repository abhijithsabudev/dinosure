/// Abstract repository for storage operations
abstract class StorageRepository {
  /// Get the saved high score
  Future<double> getHighScore();

  /// Save a high score
  Future<void> setHighScore(double score);

  /// Update high score if new score is higher
  Future<bool> updateHighScore(double newScore);

  /// Get games played count
  Future<int> getGamesPlayed();

  /// Increment games played count
  Future<void> incrementGamesPlayed();

  /// Get total distance traveled
  Future<double> getTotalDistance();

  /// Add distance to total
  Future<void> addDistance(double distance);

  /// Clear all saved data
  Future<void> clearAll();
}
