import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/game_state.dart';
import '../../domain/entities/era.dart';
import '../../domain/entities/game_objects.dart';
import 'storage_provider.dart';

/// Game state notifier for managing game state
class GameStateNotifier extends StateNotifier<GameState> {
  final Ref ref;

  GameStateNotifier(this.ref) : super(GameState.initial());

  /// Initialize the game state with best score from storage
  Future<void> initialize() async {
    try {
      final repository = await ref.watch(storageRepositoryProvider.future);
      final bestScore = await repository.getHighScore();
      state = state.copyWith(bestScore: bestScore);
    } catch (e) {
      // Handle error silently, use default best score
      state = state.copyWith(bestScore: 0);
    }
  }

  /// Save game score
  Future<bool> saveGameScore(double score) async {
    try {
      final repository = await ref.watch(storageRepositoryProvider.future);
      final isNewHigh = await repository.updateHighScore(score);
      if (isNewHigh) {
        state = state.copyWith(bestScore: score);
      }
      return isNewHigh;
    } catch (e) {
      return false;
    }
  }

  /// Record game played
  Future<void> recordGamePlayed() async {
    try {
      final repository = await ref.watch(storageRepositoryProvider.future);
      await repository.incrementGamesPlayed();
    } catch (e) {
      // Handle error silently
    }
  }

  /// Record distance traveled
  Future<void> recordDistance(double distance) async {
    try {
      final repository = await ref.watch(storageRepositoryProvider.future);
      await repository.addDistance(distance);
    } catch (e) {
      // Handle error silently
    }
  }

  /// Reset game state
  void resetGame() {
    final dino = Dino();
    dino.y = state.dino.y; // Preserve ground position
    state = GameState.initial().copyWith(bestScore: state.bestScore);
  }

  /// Update dino position
  void updateDino(Dino newDino) {
    state = state.copyWith(dino: newDino);
  }

  /// Update obstacles
  void updateObstacles(List<Obstacle> newObstacles) {
    state = state.copyWith(obstacles: newObstacles);
  }

  /// Update game score
  void updateScore(double newScore) {
    state = state.copyWith(score: newScore);
  }

  /// Update speed
  void updateSpeed(double newSpeed) {
    state = state.copyWith(speed: newSpeed);
  }

  /// Update game running state
  void setRunning(bool running) {
    state = state.copyWith(running: running);
  }

  /// Update game started state
  void setStarted(bool started) {
    state = state.copyWith(started: started);
  }

  /// Update era index
  void setEraIndex(int newIndex) {
    state = state.copyWith(eraIndex: newIndex);
  }

  /// Update era timer
  void updateEraTimer(double timer) {
    state = state.copyWith(eraTimer: timer);
  }

  /// Update earth number
  void updateEarthNumber(int newNumber) {
    state = state.copyWith(earthNumber: newNumber);
  }

  /// Update frame counter
  void updateFrame(double frame) {
    state = state.copyWith(frame: frame);
  }

  /// Update game mode
  void setMode(String newMode) {
    state = state.copyWith(mode: newMode);
  }

  /// Update transition timer
  void updateTransTimer(double timer) {
    state = state.copyWith(transTimer: timer);
  }

  /// Update screen shake
  void updateShake(double shake) {
    state = state.copyWith(shake: shake);
  }

  /// Batch update multiple fields
  void batchUpdate({
    Dino? dino,
    List<Obstacle>? obstacles,
    double? speed,
    double? score,
    bool? running,
    bool? started,
    int? eraIndex,
    double? eraTimer,
    int? earthNumber,
    double? frame,
    String? mode,
    double? transTimer,
    double? shake,
  }) {
    state = state.copyWith(
      dino: dino,
      obstacles: obstacles,
      speed: speed,
      score: score,
      running: running,
      started: started,
      eraIndex: eraIndex,
      eraTimer: eraTimer,
      earthNumber: earthNumber,
      frame: frame,
      mode: mode,
      transTimer: transTimer,
      shake: shake,
    );
  }
}

/// Provider for game state
final gameStateProvider =
    StateNotifierProvider<GameStateNotifier, GameState>((ref) {
  return GameStateNotifier(ref);
});

/// Helper provider to get the current best score
final bestScoreProvider = Provider<double>((ref) {
  final gameState = ref.watch(gameStateProvider);
  return gameState.bestScore;
});

/// Helper provider to check if game is running
final isGameRunningProvider = Provider<bool>((ref) {
  final gameState = ref.watch(gameStateProvider);
  return gameState.running;
});

/// Helper provider to get current era
final currentEraProvider = Provider<Era>((ref) {
  final gameState = ref.watch(gameStateProvider);
  return kEras[gameState.eraIndex];
});
