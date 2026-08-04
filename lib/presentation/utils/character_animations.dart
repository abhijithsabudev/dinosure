import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/era.dart';

/// Enhanced character drawing utilities with smooth animations and detailed visuals
class CharacterAnimations {
  static void drawDinoEnhanced(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.5) * 0.7;
    final bodyBobPhase = !d.jumping ? sin(gameState.frame * 0.6) * 1.5 : 0;

    canvas.save();
    canvas.translate(d.x, d.y + bodyBobPhase);

    // Body shadow
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(w * 0.5, h + 2), width: w * 0.85, height: 3),
      Paint()..color = Colors.black.withOpacity(0.15),
    );

    // Tail - animated
    final tailWave = sin(gameState.frame * 0.8) * 3;
    final tailPath = Path()
      ..moveTo(w * 0.15, h * 0.45)
      ..quadraticBezierTo(
        -w * 0.05 + tailWave,
        h * 0.35,
        -w * 0.15 + tailWave * 0.7,
        h * 0.4,
      );
    canvas.drawPath(
        tailPath,
        Paint()
          ..color = e.body
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke);

    // Main body
    final bodyPaint = Paint()..color = e.body;
    canvas.drawRect(Rect.fromLTWH(4, h * 0.35, w - 8, h * 0.55), bodyPaint);

    // Neck
    canvas.drawRect(
        Rect.fromLTWH(w * 0.38, h * 0.15, w * 0.24, h * 0.2), bodyPaint);

    // Head
    canvas.drawRect(Rect.fromLTWH(w * 0.35, 0, w * 0.5, h * 0.45), bodyPaint);

    // Head spikes
    for (int i = 0; i < 4; i++) {
      final spikeX = w * (0.42 + i * 0.12);
      canvas.drawPath(
        Path()
          ..moveTo(spikeX, 0)
          ..lineTo(spikeX - 2, -4)
          ..lineTo(spikeX + 2, -4)
          ..close(),
        bodyPaint,
      );
    }

    // Eyes - detailed
    canvas.drawCircle(
        Offset(w * 0.68, h * 0.15), 2.5, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.68, h * 0.15), 1.2,
        Paint()..color = const Color(0xFF111111));
    canvas.drawCircle(Offset(w * 0.72, h * 0.13), 0.8,
        Paint()..color = Colors.white.withOpacity(0.6));

    // Snout
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.82, h * 0.22)
        ..lineTo(w * 0.95, h * 0.2)
        ..lineTo(w * 0.93, h * 0.28)
        ..close(),
      bodyPaint,
    );

    // Front legs - animated
    final frontLegOff = legPhase * 6;
    canvas.drawRect(
        Rect.fromLTWH(8, h - 8, 5, 8 + max(0, frontLegOff)), bodyPaint);
    canvas.drawCircle(
        Offset(10.5, h + max(0, frontLegOff)), 2, bodyPaint); // Foot

    // Back legs - animated opposite
    final backLegOff = -legPhase * 6;
    canvas.drawRect(
        Rect.fromLTWH(w - 16, h - 8, 5, 8 + max(0, backLegOff)), bodyPaint);
    canvas.drawCircle(
        Offset(w - 13.5, h + max(0, backLegOff)), 2, bodyPaint); // Foot

    canvas.restore();
  }

  static void drawWhaleEnhanced(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final bob = sin(gameState.frame * 0.12) * 4;
    final tailWave = sin(gameState.frame * 0.7) * 8;

    canvas.save();
    canvas.translate(d.x, d.y + bob);

    // Water bubbles - ambient
    for (int i = 0; i < 3; i++) {
      final bubblePhase = sin(gameState.frame * 0.15 + i) * 2;
      canvas.drawCircle(
        Offset(w * (0.2 + i * 0.3), h * 0.5 + bubblePhase),
        1 + sin(gameState.frame * 0.1 + i) * 0.5,
        Paint()..color = Colors.white.withOpacity(0.3),
      );
    }

    // Main body
    final p = Paint()..color = e.body;
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(w * 0.45, h * 0.5), width: w * 0.9, height: h * 0.84),
      p,
    );

    // Fin (back)
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.02, h * 0.5)
        ..lineTo(-w * 0.22, h * 0.25)
        ..lineTo(-w * 0.22, h * 0.75)
        ..close(),
      p,
    );

    // Dorsal fin - animated
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.35, h * 0.15)
        ..lineTo(w * 0.4, -h * 0.2 + sin(gameState.frame * 0.1) * 2)
        ..lineTo(w * 0.5, h * 0.15)
        ..close(),
      p,
    );

    // Tail - animated wave
    final tailPath = Path()
      ..moveTo(w * 0.85, h * 0.45)
      ..quadraticBezierTo(
        w * 0.95 + tailWave * 0.5,
        h * 0.3,
        w + tailWave * 0.7,
        h * 0.5,
      )
      ..quadraticBezierTo(
        w * 0.95 + tailWave * 0.5,
        h * 0.7,
        w * 0.85,
        h * 0.55,
      )
      ..close();
    canvas.drawPath(tailPath, p);

    // Eye
    canvas.drawCircle(
        Offset(w * 0.72, h * 0.38), 2.5, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.72, h * 0.38), 1.2,
        Paint()..color = const Color(0xFF042C53));

    canvas.restore();
  }

  static void drawRatEnhanced(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.6);
    final earTwitch = sin(gameState.frame * 1.2) * 2;

    canvas.save();
    canvas.translate(d.x, d.y);

    final p = Paint()..color = e.body;

    // Body
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.55), width: w * 0.84, height: h * 0.7),
      p,
    );

    // Head
    canvas.drawCircle(Offset(w * 0.85, h * 0.4), w * 0.22, p);

    // Ears - animated twitch
    final earSize = 6.0;
    canvas.drawCircle(Offset(w * 0.78, h * 0.25 + earTwitch), earSize, p);
    canvas.drawCircle(Offset(w * 0.92, h * 0.25 + earTwitch * 0.7), earSize, p);

    // Inner ears
    canvas.drawCircle(Offset(w * 0.78, h * 0.25 + earTwitch), earSize * 0.5,
        Paint()..color = const Color(0xFFFFB6C1));
    canvas.drawCircle(Offset(w * 0.92, h * 0.25 + earTwitch * 0.7),
        earSize * 0.5, Paint()..color = const Color(0xFFFFB6C1));

    // Snout
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.95, h * 0.42)
        ..lineTo(w * 1.05, h * 0.4)
        ..lineTo(w * 0.95, h * 0.48)
        ..close(),
      p,
    );

    // Whiskers
    final whiskerPaint = Paint()
      ..color = e.body.withOpacity(0.6)
      ..strokeWidth = 1;
    for (int i = -1; i <= 1; i++) {
      canvas.drawLine(
        Offset(w * 0.95, h * 0.38 + i * 3),
        Offset(w * 1.08, h * 0.38 + i * 3),
        whiskerPaint,
      );
    }

    // Eyes
    canvas.drawCircle(
        Offset(w * 0.82, h * 0.35), 1.8, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.82, h * 0.35), 0.9,
        Paint()..color = const Color(0xFF111111));

    // Tail - animated curl
    final tailPaint = Paint()
      ..color = e.body
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    final tailPhase = gameState.frame * 0.4;
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.08, h * 0.5)
        ..quadraticBezierTo(-w * 0.1 + sin(tailPhase) * 5, h * 0.65, -w * 0.05,
            h * 0.25 + cos(tailPhase) * 5),
      tailPaint,
    );

    // Front legs - animated
    final legOff = legPhase * 3;
    canvas.drawRect(
        Rect.fromLTWH(w * 0.25, h * 0.85, 3.5, 6 + max(0, legOff)), p);
    canvas.drawCircle(Offset(w * 0.27, h * 0.91 + max(0, legOff)), 1.8, p);

    // Back legs - animated opposite
    canvas.drawRect(
        Rect.fromLTWH(w * 0.6, h * 0.85, 3.5, 6 + max(0, -legOff)), p);
    canvas.drawCircle(Offset(w * 0.62, h * 0.91 + max(0, -legOff)), 1.8, p);

    canvas.restore();
  }

  static void drawMonkeyEnhanced(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.5);
    final armPhase = sin(gameState.frame * 0.4 + pi) * 0.8;
    final tailPhase = sin(gameState.frame * 0.35) * 12;

    canvas.save();
    canvas.translate(d.x, d.y);

    final p = Paint()..color = e.body;

    // Tail - animated swing
    final tailPath = Path()
      ..moveTo(w * 0.5, h * 0.85)
      ..quadraticBezierTo(
        w * (0.7 + tailPhase * 0.02),
        h * (0.95 + sin(gameState.frame * 0.3) * 0.1),
        w * (0.4 + tailPhase * 0.03),
        h * 0.6,
      );
    canvas.drawPath(
        tailPath,
        Paint()
          ..color = e.body
          ..strokeWidth = 4
          ..style = PaintingStyle.stroke);

    // Body
    canvas.drawRect(Rect.fromLTWH(w * 0.28, h * 0.3, w * 0.44, h * 0.45), p);

    // Head
    canvas.drawCircle(Offset(w * 0.5, h * 0.15), w * 0.28, p);

    // Ears
    canvas.drawCircle(Offset(w * 0.28, h * 0.05), w * 0.1, p);
    canvas.drawCircle(Offset(w * 0.72, h * 0.05), w * 0.1, p);

    // Face details
    canvas.drawCircle(Offset(w * 0.5, h * 0.2), w * 0.15,
        Paint()..color = e.body.withOpacity(0.7));

    // Eyes
    canvas.drawCircle(
        Offset(w * 0.42, h * 0.1), 2, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.42, h * 0.1), 0.9,
        Paint()..color = const Color(0xFF111111));
    canvas.drawCircle(
        Offset(w * 0.58, h * 0.1), 2, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.58, h * 0.1), 0.9,
        Paint()..color = const Color(0xFF111111));

    // Arms - animated swing
    final armPaint = Paint()
      ..color = e.body
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.28, h * 0.4),
      Offset(w * (0.1 + armPhase * 0.15), h * (0.5 + armPhase * 0.08)),
      armPaint,
    );
    canvas.drawLine(
      Offset(w * 0.72, h * 0.4),
      Offset(w * (0.9 - armPhase * 0.15), h * (0.5 + armPhase * 0.08)),
      armPaint,
    );

    // Hands
    canvas.drawCircle(
        Offset(w * (0.1 + armPhase * 0.15), h * (0.5 + armPhase * 0.08)),
        1.5,
        p);
    canvas.drawCircle(
        Offset(w * (0.9 - armPhase * 0.15), h * (0.5 + armPhase * 0.08)),
        1.5,
        p);

    // Legs - animated
    final legOff = legPhase * 4;
    canvas.drawRect(
        Rect.fromLTWH(w * 0.32, h * 0.72, 5, h * 0.28 + max(0, legOff)), p);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.56, h * 0.72, 5, h * 0.28 + max(0, -legOff)), p);

    // Feet
    canvas.drawCircle(Offset(w * 0.345, h + max(0, legOff)), 2.2, p);
    canvas.drawCircle(Offset(w * 0.585, h + max(0, -legOff)), 2.2, p);

    canvas.restore();
  }

  static void drawBipedEnhanced(
      Canvas canvas, dynamic gameState, Era e, double w, double h,
      {String? hat, required bool tie}) {
    final d = gameState.dino;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.5);
    final armPhase = sin(gameState.frame * 0.4 + pi) * 0.6;
    final headBob = sin(gameState.frame * 0.3) * 0.5;

    canvas.save();
    canvas.translate(d.x, d.y);

    final p = Paint()..color = e.body;

    // Body
    canvas.drawRect(Rect.fromLTWH(w * 0.25, h * 0.25, w * 0.5, h * 0.5), p);

    // Head - with bob animation
    canvas.drawCircle(Offset(w * 0.5, h * 0.15 + headBob), w * 0.28, p);

    // Neck
    canvas.drawRect(Rect.fromLTWH(w * 0.42, h * 0.18, w * 0.16, h * 0.08), p);

    // Eyes
    canvas.drawCircle(
        Offset(w * 0.42, h * 0.08 + headBob), 2, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.42, h * 0.08 + headBob), 0.9,
        Paint()..color = const Color(0xFF111111));
    canvas.drawCircle(
        Offset(w * 0.58, h * 0.08 + headBob), 2, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w * 0.58, h * 0.08 + headBob), 0.9,
        Paint()..color = const Color(0xFF111111));

    // Mouth - simple
    canvas.drawLine(
      Offset(w * 0.45, h * 0.18 + headBob),
      Offset(w * 0.55, h * 0.18 + headBob),
      Paint()..color = Colors.black.withOpacity(0.4),
    );

    // Hat variations
    if (hat == 'hardhat') {
      canvas.drawArc(
        Rect.fromCircle(
            center: Offset(w * 0.5, h * 0.06 + headBob), radius: w * 0.3),
        pi,
        pi,
        true,
        Paint()..color = const Color(0xFFEF9F27),
      );
      canvas.drawRect(
        Rect.fromLTWH(w * 0.35, h * 0.05 + headBob, w * 0.3, 2),
        Paint()..color = const Color(0xFF333333),
      );
    }
    if (hat == 'fedora') {
      canvas.drawRect(Rect.fromLTWH(w * 0.18, h * 0.02 + headBob, w * 0.64, 3),
          Paint()..color = const Color(0xFF2C2C2A));
      canvas.drawArc(
        Rect.fromCircle(
            center: Offset(w * 0.5, h * 0.02 + headBob), radius: w * 0.2),
        pi,
        pi,
        true,
        Paint()..color = const Color(0xFF2C2C2A),
      );
    }

    // Tie/badge
    if (tie) {
      canvas.drawRect(Rect.fromLTWH(w * 0.47, h * 0.28, w * 0.06, h * 0.25),
          Paint()..color = const Color(0xFF993C1D));
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.05,
          Paint()..color = const Color(0xFFCC6633));
    }

    // Arms - animated swing
    final armPaint = Paint()
      ..color = e.body
      ..strokeWidth = 3.2
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.25, h * 0.35),
      Offset(w * (0.1 + armPhase * 0.12), h * (0.55 + armPhase * 0.1)),
      armPaint,
    );
    canvas.drawLine(
      Offset(w * 0.75, h * 0.35),
      Offset(w * (0.9 - armPhase * 0.12), h * (0.55 - armPhase * 0.1)),
      armPaint,
    );

    // Hands
    canvas.drawCircle(
        Offset(w * (0.1 + armPhase * 0.12), h * (0.55 + armPhase * 0.1)),
        1.5,
        p);
    canvas.drawCircle(
        Offset(w * (0.9 - armPhase * 0.12), h * (0.55 - armPhase * 0.1)),
        1.5,
        p);

    // Legs - animated
    final legOff = legPhase * 5;
    canvas.drawRect(
        Rect.fromLTWH(w * 0.3, h * 0.72, w * 0.16, h * 0.28 + max(0, legOff)),
        p);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.54, h * 0.72, w * 0.16, h * 0.28 + max(0, -legOff)),
        p);

    // Feet
    canvas.drawCircle(Offset(w * 0.38, h + max(0, legOff)), 2.2, p);
    canvas.drawCircle(Offset(w * 0.62, h + max(0, -legOff)), 2.2, p);

    canvas.restore();
  }
}
