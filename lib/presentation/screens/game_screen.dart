import 'dart:async';
import 'dart:math';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/game_hud.dart';
import '../widgets/loading_screen.dart';
import '../../flame/game.dart' as flame_game_module;

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  late flame_game_module.DinosureGame _game;
  final Random _rng = Random();
  bool _isInitialized = false;

  static const double W = 600;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _game = flame_game_module.DinosureGame();
    _initializeGame();
  }

  Future<void> _initializeGame() async {
    try {
      // Wait for the game's onLoad() to complete (called automatically by GameWidget)
      await _game.initializationComplete;

      // Initialize ambience
      await _initializeAmbience();

      // Mark as initialized
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Initialization failed: $e')),
        );
      }
    }
  }

  Future<void> _initializeAmbience() async {
    for (int i = 0; i < 3; i++) {
      _game.clouds
          .add(Offset(_rng.nextDouble() * W, 20 + _rng.nextDouble() * 40));
      _game.cloudW.add(40 + _rng.nextDouble() * 30);
      _game.cloudSpeed.add(0.2 + _rng.nextDouble() * 0.3);
    }
    for (int i = 0; i < 20; i++) {
      _game.groundBumpX.add(_rng.nextDouble() * W);
      _game.groundBumpSize.add(2 + _rng.nextDouble() * 3);
    }
    for (int i = 0; i < 12; i++) {
      _game.bubbles.add(Offset(
          _rng.nextDouble() * W, _game.groundY - _rng.nextDouble() * 140));
      _game.bubbleSpeed.add(0.3 + _rng.nextDouble() * 0.5);
    }
    for (int i = 0; i < 6; i++) {
      _game.farHillX.add(i * 130.0);
      _game.farHillR.add(60 + _rng.nextDouble() * 30);
    }
    for (int i = 0; i < 10; i++) {
      _game.ambient.add(Offset(
          _rng.nextDouble() * W, _rng.nextDouble() * (_game.groundY - 30)));
      _game.ambientSpeed.add(0.15 + _rng.nextDouble() * 0.3);
      _game.ambientPhase.add(_rng.nextDouble() * 10);
    }
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Focus(
        autofocus: true,
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.space ||
                  event.logicalKey == LogicalKeyboardKey.arrowUp ||
                  event.logicalKey == LogicalKeyboardKey.keyW ||
                  event.logicalKey == LogicalKeyboardKey.enter)) {
            _game.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: SafeArea(
          child: Stack(
            children: [
              // Always build GameWidget so Flame can initialize
              GameWidget(game: _game),
              // Show loading screen overlay while initializing
              if (!_isInitialized)
                Container(
                  color: Colors.black,
                  child: const Center(
                    child: LoadingScreen(),
                  ),
                ),
              // Show HUD only when initialized
              if (_isInitialized)
                Positioned(
                  top: 8,
                  left: 0,
                  right: 0,
                  child: GameHud(
                    score: _game.score,
                    bestScore: _game.bestScore,
                    earthNumber: _game.earthNumber,
                    era: _game.era,
                  ),
                ),
              if (_isInitialized && !_game.started)
                Positioned(
                  bottom: 24,
                  left: 0,
                  right: 0,
                  child: Text(
                    'Tap, click, space, W, or arrow up to start',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ),
              if (_isInitialized &&
                  _game.started &&
                  !_game.running &&
                  _game.mode == 'play')
                Positioned(
                  bottom: 24,
                  left: 0,
                  right: 0,
                  child: Text(
                    'Game over — tap to try again',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
