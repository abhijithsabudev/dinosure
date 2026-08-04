import 'package:flutter/foundation.dart';
import 'game_objects.dart';

/// Game state entity for managing the game state
@immutable
class GameState {
  final Dino dino;
  final List<Obstacle> obstacles;
  final double speed;
  final double score;
  final bool running;
  final bool started;
  final int eraIndex;
  final double eraTimer;
  final int earthNumber;
  final double bestScore;
  final double frame;
  final String mode;
  final double transTimer;
  final double shake;

  const GameState({
    required this.dino,
    required this.obstacles,
    required this.speed,
    required this.score,
    required this.running,
    required this.started,
    required this.eraIndex,
    required this.eraTimer,
    required this.earthNumber,
    required this.bestScore,
    required this.frame,
    required this.mode,
    required this.transTimer,
    required this.shake,
  });

  /// Create a copy of this state with some fields replaced
  GameState copyWith({
    Dino? dino,
    List<Obstacle>? obstacles,
    double? speed,
    double? score,
    bool? running,
    bool? started,
    int? eraIndex,
    double? eraTimer,
    int? earthNumber,
    double? bestScore,
    double? frame,
    String? mode,
    double? transTimer,
    double? shake,
  }) {
    return GameState(
      dino: dino ?? this.dino,
      obstacles: obstacles ?? this.obstacles,
      speed: speed ?? this.speed,
      score: score ?? this.score,
      running: running ?? this.running,
      started: started ?? this.started,
      eraIndex: eraIndex ?? this.eraIndex,
      eraTimer: eraTimer ?? this.eraTimer,
      earthNumber: earthNumber ?? this.earthNumber,
      bestScore: bestScore ?? this.bestScore,
      frame: frame ?? this.frame,
      mode: mode ?? this.mode,
      transTimer: transTimer ?? this.transTimer,
      shake: shake ?? this.shake,
    );
  }

  /// Factory to create an initial game state
  factory GameState.initial() {
    final dino = Dino();
    // Position dino on ground (H=200, groundY=170, charH=42)
    dino.y = 170 - 42;
    return GameState(
      dino: dino,
      obstacles: [],
      speed: 5,
      score: 0,
      running: false,
      started: false,
      eraIndex: 0,
      eraTimer: 0,
      earthNumber: 1,
      bestScore: 0,
      frame: 0,
      mode: 'play',
      transTimer: 0,
      shake: 0,
    );
  }
}
