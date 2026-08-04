import 'dart:async';
import 'dart:math';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../domain/entities/era.dart';
import '../services/storage_service.dart';
import '../viewmodels/game_viewmodel.dart';
import 'components/dino_component.dart';
import 'components/obstacle_component.dart';
import 'components/backdrop_component.dart';

class DinosureGame extends FlameGame with TapDetector, KeyboardEvents {
  static const double gameWidth = 600;
  static const double gameHeight = 200;
  static const double eraSeconds = 60.0;

  late GameViewModel _viewModel;
  late DinoComponent _dino;
  late BackdropComponent _backdrop;

  // Game state
  List<ObstacleComponent> obstacles = [];
  double speed = 5;
  double score = 0;
  double bestScore = 0;
  bool running = false;
  bool started = false;
  double spawnTimer = 50;

  int eraIndex = 0;
  double eraTimer = 0;
  int earthNumber = 1;

  String mode = 'play'; // 'play', 'transition'
  double transTimer = 0;
  EraEvent? currentEvent;
  double shake = 0;
  double frame = 0;

  // Ambience
  List<Offset> clouds = [];
  List<double> cloudW = [];
  List<double> cloudSpeed = [];
  List<double> groundBumpX = [];
  List<double> groundBumpSize = [];
  List<Offset> bubbles = [];
  List<double> bubbleSpeed = [];
  List<double> farHillX = [];
  List<double> farHillR = [];
  List<Offset> ambient = [];
  List<double> ambientSpeed = [];
  List<double> ambientPhase = [];

  Era get era => kEras[eraIndex];
  double get groundY => gameHeight - 30;

  final Random _rng = Random();
  late final Completer<void> _initCompleter;

  DinosureGame() {
    _initCompleter = Completer<void>();
  }

  Future<void> get initializationComplete => _initCompleter.future;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Initialize storage and view model
    final storageService = StorageService();
    _viewModel = GameViewModel(storageService: storageService);
    await _viewModel.storageService.init();
    await _viewModel.initialize();
    bestScore = _viewModel.cachedHighScore ?? 0.0;

    // Create components
    _backdrop = BackdropComponent(gameState: this)..position = Vector2(0, 0);
    add(_backdrop);

    _dino = DinoComponent(gameState: this)
      ..position = Vector2(50, groundY - 42);
    add(_dino);

    _resetGame();

    // Signal that initialization is complete
    if (!_initCompleter.isCompleted) {
      _initCompleter.complete();
    }
  }

  void _resetGame() {
    _dino.reset(groundY);
    obstacles.clear();
    for (final obs in children.whereType<ObstacleComponent>()) {
      obs.removeFromParent();
    }
    speed = 5;
    score = 0;
    running = true;
    started = true;
    mode = 'play';
    earthNumber = 1;
    _setEra(0, resetSpeed: false);
  }

  void _setEra(int idx, {bool resetSpeed = false}) {
    eraIndex = idx % kEras.length;
    eraTimer = 0;
    if (resetSpeed) speed = 5;
    spawnTimer = 50;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!running) return;

    frame += dt * 60;

    if (mode == 'transition') {
      _updateTransition(dt);
      return;
    }

    _updateGameplay(dt);
    _updateAmbience(dt);
  }

  void _updateGameplay(double dt) {
    // Spawn obstacles
    spawnTimer -= dt * 60;
    if (spawnTimer <= 0) {
      _spawnObstacle(era.kind);
      spawnTimer = 60 + _rng.nextDouble() * 45;
    }

    // Remove off-screen obstacles
    obstacles.removeWhere((o) {
      if (o.position.x + o.width_inner < 0) {
        o.removeFromParent();
        return true;
      }
      return false;
    });

    // Move obstacles
    for (final obs in obstacles) {
      obs.position.x -= speed * dt * 60;
    }

    // Check collisions
    _checkCollisions();

    // Update speed
    speed = min(speed + 0.0006 * dt * 60, 8);

    // Update score
    score += dt * 60;

    // Check era progression
    eraTimer += dt * 60;
    if (eraTimer >= eraSeconds * 60) {
      _startTransition();
    }
  }

  void _updateTransition(double dt) {
    transTimer += dt * 60;
    if (shake > 0.3) shake *= 0.93;

    final dur = currentEvent!.type == 'generic' ? 140.0 : 170.0;
    if (transTimer >= dur) {
      final wrapping = eraIndex == kEras.length - 1;
      if (wrapping) {
        earthNumber++;
        _setEra(0, resetSpeed: true);
      } else {
        _setEra(eraIndex + 1, resetSpeed: false);
      }
      mode = 'play';
    }

    score += dt * 60;
  }

  void _startTransition() {
    mode = 'transition';
    transTimer = 0;
    obstacles.clear();
    for (final obs in children.whereType<ObstacleComponent>()) {
      obs.removeFromParent();
    }
    currentEvent = kEraEvents[eraIndex];
    if (currentEvent!.type == 'asteroid' || currentEvent!.type == 'nuclear') {
      shake = 14;
    }
  }

  void _spawnObstacle(String kind) {
    final h = 18 + _rng.nextDouble() * 20;
    final dbl = _rng.nextDouble() < 0.2;
    final obstacle = ObstacleComponent(
      gameState: this,
      x: gameWidth + 10,
      y: groundY - h,
      w: 14 + _rng.nextDouble() * 8,
      h: h,
      kind: kind,
      dbl: dbl,
    );
    add(obstacle);
    obstacles.add(obstacle);
  }

  void _updateAmbience(double dt) {
    final fe = dt * 60;

    for (int i = 0; i < clouds.length; i++) {
      double nx = clouds[i].dx - cloudSpeed[i] * fe;
      if (nx < -50) nx = gameWidth + 50;
      clouds[i] = Offset(nx, clouds[i].dy);
    }

    for (int i = 0; i < groundBumpX.length; i++) {
      groundBumpX[i] -= speed * 0.6 * fe;
      if (groundBumpX[i] < -5) groundBumpX[i] = gameWidth + 5;
    }

    for (int i = 0; i < bubbles.length; i++) {
      double ny = bubbles[i].dy - bubbleSpeed[i] * fe;
      double nx = bubbles[i].dx;
      if (ny < 0) {
        ny = groundY;
        nx = _rng.nextDouble() * gameWidth;
      }
      bubbles[i] = Offset(nx, ny);
    }

    for (int i = 0; i < farHillX.length; i++) {
      farHillX[i] -= speed * 0.15 * fe;
      if (farHillX[i] < -80) farHillX[i] = gameWidth + 80;
    }

    for (int i = 0; i < ambient.length; i++) {
      double nx = ambient[i].dx - ambientSpeed[i] * fe;
      if (nx < -5) nx = gameWidth + 5;
      ambient[i] = Offset(nx, ambient[i].dy);
    }
  }

  void _checkCollisions() {
    for (final obs in obstacles) {
      final dinoX = _dino.position.x;
      final dinoY = _dino.position.y;
      final dinoW = _dino.width;
      final dinoH = _dino.height;

      final hit = dinoX + 6 < obs.position.x + obs.width_inner - 4 &&
          dinoX + dinoW - 6 > obs.position.x &&
          dinoY + 4 < obs.position.y + obs.height_inner &&
          dinoY + dinoH > obs.position.y + 4;

      if (hit) {
        running = false;
        _viewModel.recordGamePlayed();
        _viewModel.recordDistance(score);
        if (score > bestScore) {
          _viewModel.saveGameScore(score);
          bestScore = score;
        }
      }
    }
  }

  @override
  void onTap() {
    if (!started || !running) {
      _resetGame();
      return;
    }
    if (mode != 'play') return;
    _dino.jump();
  }

  @override
  KeyEventResult onKeyEvent(
      KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (event is KeyDownEvent) {
      final key = event.logicalKey;

      // Check for jump keys: Space, W, Arrow Up, or Enter
      if (key == LogicalKeyboardKey.space ||
          key == LogicalKeyboardKey.keyW ||
          key == LogicalKeyboardKey.arrowUp ||
          key == LogicalKeyboardKey.enter) {
        onTap();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Apply screen shake if in transition
    if (shake > 0.3) {
      canvas.save();
      final rnd = Random();
      canvas.translate(
        (rnd.nextDouble() - 0.5) * shake,
        (rnd.nextDouble() - 0.5) * shake,
      );
      canvas.restore();
    }
  }
}
