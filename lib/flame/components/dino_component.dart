import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../domain/entities/era.dart';
import '../game.dart';

class DinoComponent extends PositionComponent {
  final DinosureGame gameState;

  double vy = 0;
  bool jumping = false;
  double runAnimationFrame = 0; // For leg animation
  static const double gravity = 0.9;

  DinoComponent({required this.gameState}) : super();

  @override
  void onLoad() {
    super.onLoad();
    final era = gameState.era;
    width = era.charW;
    height = era.charH;
  }

  void reset(double groundY) {
    position = Vector2(50, groundY - height);
    vy = 0;
    jumping = false;
    runAnimationFrame = 0;
  }

  void jump() {
    if (!jumping) {
      vy = -13;
      jumping = true;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    final fe = dt * 60;

    // Apply gravity
    vy += gravity * fe;
    position.y += vy * fe;

    // Ground collision
    final groundY = gameState.groundY;
    if (position.y > groundY - height) {
      position.y = groundY - height;
      vy = 0;
      jumping = false;
    }

    // Update dimensions based on era
    final era = gameState.era;
    width = era.charW;
    height = era.charH;

    // Update running animation
    if (gameState.running) {
      runAnimationFrame += fe * 0.15;
      if (runAnimationFrame > 2 * math.pi) {
        runAnimationFrame -= 2 * math.pi;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    _drawCharacter(canvas, gameState.era);
  }

  void _drawCharacter(Canvas canvas, Era e) {
    final bodyPaint = Paint()..color = e.body;
    final accentPaint = Paint()..color = e.accent;
    final whitePaint = Paint()..color = Colors.white;
    final blackPaint = Paint()..color = Colors.black;

    const String charType = 'dino';

    if (charType == 'dino') {
      // T-REX DESIGN - Proper dinosaur proportions
      // Calculate animation offsets
      final legOffset = math.sin(runAnimationFrame) * 1.5;
      final bodyBobble =
          jumping ? 0.0 : math.sin(runAnimationFrame * 0.5) * 0.3;
      final bodyTilt = jumping ? -0.2 : 0.0;

      canvas.save();
      canvas.translate(width / 2, height - 8);

      if (jumping) {
        canvas.rotate(bodyTilt * 0.5);
      }

      canvas.translate(-width / 2, -(height - 8));

      // === POWERFUL HIND LEGS ===
      // Back left leg (thick and muscular)
      final backLeftX = 12 + legOffset;
      canvas.drawRect(
        Rect.fromLTWH(backLeftX - 2, height - 10 + bodyBobble, 5, 10),
        bodyPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(backLeftX - 3, height, 8, 2),
        bodyPaint,
      );

      // Back right leg
      final backRightX = 28 - legOffset;
      canvas.drawRect(
        Rect.fromLTWH(backRightX - 2, height - 10 + bodyBobble, 5, 10),
        bodyPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(backRightX - 3, height, 8, 2),
        bodyPaint,
      );

      // === BODY (MASSIVE) ===
      final bodyPath = Path();
      bodyPath.moveTo(10, 18 + bodyBobble);
      bodyPath.lineTo(30, 14 + bodyBobble);
      bodyPath.lineTo(32, 20 + bodyBobble);
      bodyPath.lineTo(28, 26 + bodyBobble);
      bodyPath.lineTo(8, 24 + bodyBobble);
      bodyPath.close();
      canvas.drawPath(bodyPath, bodyPaint);

      canvas.drawRect(
        Rect.fromLTWH(8, 10 + bodyBobble, 24, 10),
        bodyPaint,
      );

      // === TAIL (LONG AND HEAVY) ===
      final tailBend = jumping ? 0.0 : math.sin(runAnimationFrame * 0.6) * 2;

      final tailPath = Path();
      tailPath.moveTo(6, 16 + bodyBobble);
      tailPath.quadraticBezierTo(
        (2 - tailBend).toDouble(),
        (22 + bodyBobble).toDouble(),
        (0 + tailBend * 0.5).toDouble(),
        (28 + bodyBobble).toDouble(),
      );

      final tailStroke = Paint()
        ..color = e.accent
        ..strokeWidth = 3.5
        ..style = PaintingStyle.stroke;
      canvas.drawPath(tailPath, tailStroke);

      canvas.drawPath(
        Path()
          ..moveTo(6, 16 + bodyBobble)
          ..quadraticBezierTo(
            (2 - tailBend).toDouble(),
            (22 + bodyBobble).toDouble(),
            (0 + tailBend * 0.5).toDouble(),
            (28 + bodyBobble).toDouble(),
          )
          ..lineTo(
              (1 + tailBend * 0.5).toDouble(), (27 + bodyBobble).toDouble())
          ..quadraticBezierTo(
            (3 - tailBend * 0.8).toDouble(),
            (21 + bodyBobble).toDouble(),
            7.5,
            (15 + bodyBobble).toDouble(),
          )
          ..close(),
        bodyPaint,
      );

      // === NECK ===
      final neckPath = Path();
      neckPath.moveTo(28, 10 + bodyBobble);
      neckPath.lineTo(32, 6 + bodyBobble);
      neckPath.lineTo(33, 8 + bodyBobble);
      neckPath.lineTo(29, 12 + bodyBobble);
      neckPath.close();
      canvas.drawPath(neckPath, bodyPaint);

      // === MASSIVE HEAD ===
      canvas.drawRect(
        Rect.fromLTWH(32, 4 + bodyBobble, 8, 4),
        bodyPaint,
      );

      canvas.drawOval(
        Rect.fromLTWH(33, 0 + bodyBobble, 7, 6),
        bodyPaint,
      );

      canvas.drawRect(
        Rect.fromLTWH(34, -1 + bodyBobble, 5, 1.5),
        accentPaint,
      );

      // === TEETH ===
      for (int i = 0; i < 3; i++) {
        final teethPath = Path();
        teethPath.moveTo(32 + (i * 2.5), 5 + bodyBobble);
        teethPath.lineTo(33 + (i * 2.5), 7 + bodyBobble);
        teethPath.lineTo(32.8 + (i * 2.5), 5 + bodyBobble);
        teethPath.close();
        canvas.drawPath(teethPath, whitePaint);
      }

      // === EYES (Fierce and intelligent) ===
      canvas.drawCircle(
        Offset(37, 2 + bodyBobble),
        1.5,
        accentPaint,
      );

      canvas.drawCircle(
        Offset(37, 2 + bodyBobble),
        1,
        whitePaint,
      );

      canvas.drawCircle(
        Offset(37, 2.2 + bodyBobble),
        0.6,
        blackPaint,
      );

      canvas.drawCircle(
        Offset(37.3, 1.8 + bodyBobble),
        0.25,
        whitePaint,
      );

      // Nostril
      canvas.drawCircle(
        Offset(39.5, 6 + bodyBobble),
        0.4,
        blackPaint,
      );

      // === TINY ARMS ===
      final armStroke = Paint()
        ..color = e.accent
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      canvas.drawLine(
        Offset(20, 16 + bodyBobble),
        Offset(18, 18 + bodyBobble),
        armStroke,
      );

      canvas.drawLine(
        Offset(26, 16 + bodyBobble),
        Offset(28, 18 + bodyBobble),
        armStroke,
      );

      // === BACK RIDGES ===
      for (int i = 0; i < 4; i++) {
        final spikeX = 12 + (i * 4.0);
        final spikeY = 9 + bodyBobble - (i * 0.5);
        canvas.drawLine(
          Offset(spikeX, spikeY),
          Offset(spikeX - 0.8, spikeY - 2.5),
          accentPaint,
        );
      }

      canvas.restore();
    }
  }
}
