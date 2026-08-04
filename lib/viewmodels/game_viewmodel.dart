import '../services/storage_service.dart';

class GameViewModel {
  final StorageService storageService;

  GameViewModel({required this.storageService});

  double? _cachedHighScore;
  int? _cachedGamesPlayed;
  double? _cachedTotalDistance;

  // Getters
  double? get cachedHighScore => _cachedHighScore;
  int? get cachedGamesPlayed => _cachedGamesPlayed;
  double? get cachedTotalDistance => _cachedTotalDistance;

  // Initialize view model
  Future<void> initialize() async {
    _cachedHighScore = await storageService.getHighScore();
    _cachedGamesPlayed = await storageService.getGamesPlayed();
    _cachedTotalDistance = await storageService.getTotalDistance();
  }

  // Update high score
  Future<bool> saveGameScore(double score) async {
    final isNewHighScore = await storageService.updateHighScore(score);
    if (isNewHighScore) {
      _cachedHighScore = score;
    }
    return isNewHighScore;
  }

  // Increment games played
  Future<void> recordGamePlayed() async {
    await storageService.incrementGamesPlayed();
    _cachedGamesPlayed = await storageService.getGamesPlayed();
  }

  // Add distance to total
  Future<void> recordDistance(double distance) async {
    await storageService.addDistance(distance);
    _cachedTotalDistance = await storageService.getTotalDistance();
  }

  // Get formatted high score
  int getFormattedHighScore() {
    return ((_cachedHighScore ?? 0.0) / 5).floor();
  }

  // Get formatted total distance
  int getFormattedTotalDistance() {
    return ((_cachedTotalDistance ?? 0.0) / 5).floor();
  }
}
