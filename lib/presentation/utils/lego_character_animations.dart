import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/entities/era.dart';

/// LEGO-themed character drawing utilities with blocky, vintage vibes
class LEGOCharacterAnimations {
  /// Draw LEGO brick studs for texture
  static void _drawLegoStuds(
      Canvas canvas, Rect area, Color color, int studCount) {
    final studSize = area.width / (studCount * 1.5);
    final spacing = area.width / studCount;

    for (int i = 0; i < studCount; i++) {
      canvas.drawCircle(
        Offset(area.left + spacing * i + spacing / 2,
            area.top + area.height * 0.5),
        studSize * 0.3,
        Paint()..color = color.withOpacity(0.7),
      );
    }
  }

  /// Draw outline for LEGO block effect
  static void _drawLegoOutline(
      Canvas canvas, Rect rect, Color color, double strokeWidth) {
    canvas.drawRect(
      rect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
  }

  static void drawDinoLEGO(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.5);

    canvas.save();
    canvas.translate(d.x, d.y);

    // Shadow
    canvas.drawRect(
      Rect.fromLTWH(w * 0.1, h + 1, w * 0.8, 2),
      Paint()..color = Colors.black.withOpacity(0.2),
    );

    final bodyColor = e.body;
    final accentColor = e.accent;

    // Back legs
    final backLegY = h - 6;
    final backLegOff = legPhase * 3;
    canvas.drawRect(Rect.fromLTWH(w * 0.15, backLegY + backLegOff, 5, 6),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas,
        Rect.fromLTWH(w * 0.15, backLegY + backLegOff, 5, 6), Colors.black, 1);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.15, h, 5, 3), Paint()..color = accentColor);

    final backLegOff2 = -legPhase * 3;
    canvas.drawRect(Rect.fromLTWH(w * 0.3, backLegY + backLegOff2, 5, 6),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas,
        Rect.fromLTWH(w * 0.3, backLegY + backLegOff2, 5, 6), Colors.black, 1);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.3, h, 5, 3), Paint()..color = accentColor);

    // Main body
    canvas.drawRect(Rect.fromLTWH(w * 0.1, h * 0.4, w * 0.6, h * 0.45),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.1, h * 0.4, w * 0.6, h * 0.45),
        Colors.black, 1.5);
    _drawLegoStuds(canvas, Rect.fromLTWH(w * 0.1, h * 0.4, w * 0.6, h * 0.45),
        bodyColor, 3);

    // Front legs
    final frontLegY = h - 6;
    final frontLegOff = -legPhase * 3;
    canvas.drawRect(Rect.fromLTWH(w * 0.65, frontLegY + frontLegOff, 5, 6),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.65, frontLegY + frontLegOff, 5, 6),
        Colors.black,
        1);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.65, h, 5, 3), Paint()..color = accentColor);

    final frontLegOff2 = legPhase * 3;
    canvas.drawRect(Rect.fromLTWH(w * 0.8, frontLegY + frontLegOff2, 5, 6),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.8, frontLegY + frontLegOff2, 5, 6),
        Colors.black,
        1);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.8, h, 5, 3), Paint()..color = accentColor);

    // Neck
    canvas.drawRect(Rect.fromLTWH(w * 0.48, h * 0.22, 8, h * 0.2),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.48, h * 0.22, 8, h * 0.2), Colors.black, 1);

    // Head
    canvas.drawRect(Rect.fromLTWH(w * 0.42, 0, w * 0.35, h * 0.35),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.42, 0, w * 0.35, h * 0.35),
        Colors.black, 1.5);
    _drawLegoStuds(
        canvas, Rect.fromLTWH(w * 0.42, 0, w * 0.35, h * 0.35), bodyColor, 3);

    // Head spikes
    for (int i = 0; i < 3; i++) {
      canvas.drawRect(Rect.fromLTWH(w * (0.48 + i * 0.08), -5, 4, 5),
          Paint()..color = accentColor);
      _drawLegoOutline(canvas, Rect.fromLTWH(w * (0.48 + i * 0.08), -5, 4, 5),
          Colors.black, 0.8);
    }

    // Eyes
    canvas.drawRect(
        Rect.fromLTWH(w * 0.58, h * 0.08, 4, 4), Paint()..color = Colors.white);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.58, h * 0.08, 4, 4), Colors.black, 0.8);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.59, h * 0.09, 2, 2), Paint()..color = Colors.black);

    canvas.drawRect(
        Rect.fromLTWH(w * 0.68, h * 0.08, 4, 4), Paint()..color = Colors.white);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.68, h * 0.08, 4, 4), Colors.black, 0.8);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.69, h * 0.09, 2, 2), Paint()..color = Colors.black);

    // Snout
    canvas.drawRect(
        Rect.fromLTWH(w * 0.75, h * 0.18, 6, 4), Paint()..color = accentColor);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.75, h * 0.18, 6, 4), Colors.black, 0.8);

    canvas.restore();
  }

  static void drawWhaleLEGO(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final bob = sin(gameState.frame * 0.12) * 2;
    final tailWave = sin(gameState.frame * 0.7) * 3;

    canvas.save();
    canvas.translate(d.x, d.y + bob);

    final bodyColor = e.body;
    final accentColor = e.accent;

    // Main body
    canvas.drawRect(Rect.fromLTWH(w * 0.05, h * 0.2, w * 0.8, h * 0.6),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.05, h * 0.2, w * 0.8, h * 0.6),
        Colors.black, 1.5);
    _drawLegoStuds(canvas, Rect.fromLTWH(w * 0.05, h * 0.2, w * 0.8, h * 0.6),
        bodyColor, 4);

    // Back fin
    canvas.drawRect(Rect.fromLTWH(w * 0.02, h * 0.35, 6, h * 0.3),
        Paint()..color = accentColor);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.02, h * 0.35, 6, h * 0.3), Colors.black, 1);

    // Dorsal fin
    canvas.drawRect(
        Rect.fromLTWH(
            w * 0.35, h * 0.15 + sin(gameState.frame * 0.1) * 2, 6, h * 0.15),
        Paint()..color = accentColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(
            w * 0.35, h * 0.15 + sin(gameState.frame * 0.1) * 2, 6, h * 0.15),
        Colors.black,
        1);

    // Tail
    canvas.drawRect(Rect.fromLTWH(w * 0.82 + tailWave, h * 0.3, 8, h * 0.4),
        Paint()..color = accentColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.82 + tailWave, h * 0.3, 8, h * 0.4),
        Colors.black,
        1);

    // Eye
    canvas.drawRect(
        Rect.fromLTWH(w * 0.7, h * 0.35, 4, 4), Paint()..color = Colors.white);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.7, h * 0.35, 4, 4), Colors.black, 0.8);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.71, h * 0.36, 2, 2), Paint()..color = Colors.black);

    canvas.restore();
  }

  static void drawRatLEGO(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.6);

    canvas.save();
    canvas.translate(d.x, d.y);

    final bodyColor = e.body;
    final accentColor = e.accent;

    // Legs
    canvas.drawRect(Rect.fromLTWH(w * 0.12, h - 6 + legPhase, 4, 6),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.12, h - 6 + legPhase, 4, 6),
        Colors.black, 1);

    canvas.drawRect(Rect.fromLTWH(w * 0.26, h - 6 - legPhase, 4, 6),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.26, h - 6 - legPhase, 4, 6),
        Colors.black, 1);

    // Body
    canvas.drawRect(Rect.fromLTWH(w * 0.1, h * 0.3, w * 0.5, h * 0.5),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.1, h * 0.3, w * 0.5, h * 0.5),
        Colors.black, 1.5);
    _drawLegoStuds(canvas, Rect.fromLTWH(w * 0.1, h * 0.3, w * 0.5, h * 0.5),
        bodyColor, 3);

    // Head
    canvas.drawRect(Rect.fromLTWH(w * 0.58, h * 0.25, w * 0.28, h * 0.45),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.58, h * 0.25, w * 0.28, h * 0.45),
        Colors.black,
        1.5);

    // Ears
    canvas.drawRect(
        Rect.fromLTWH(w * 0.62, h * 0.15, 5, 8), Paint()..color = accentColor);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.62, h * 0.15, 5, 8), Colors.black, 0.8);

    canvas.drawRect(
        Rect.fromLTWH(w * 0.78, h * 0.15, 5, 8), Paint()..color = accentColor);
    _drawLegoOutline(
        canvas, Rect.fromLTWH(w * 0.78, h * 0.15, 5, 8), Colors.black, 0.8);

    // Eyes
    canvas.drawRect(
        Rect.fromLTWH(w * 0.68, h * 0.35, 3, 3), Paint()..color = Colors.white);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.77, h * 0.35, 3, 3), Paint()..color = Colors.white);

    // Tail
    canvas.drawRect(
        Rect.fromLTWH(w * 0.52, h * 0.5, 8, 2), Paint()..color = accentColor);

    // Front legs
    canvas.drawRect(Rect.fromLTWH(w * 0.6, h - 6 - legPhase, 4, 6),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.6, h - 6 - legPhase, 4, 6),
        Colors.black, 1);

    canvas.drawRect(Rect.fromLTWH(w * 0.74, h - 6 + legPhase, 4, 6),
        Paint()..color = bodyColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.74, h - 6 + legPhase, 4, 6),
        Colors.black, 1);

    canvas.restore();
  }

  static void drawMonkeyLEGO(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final armSwing = sin(gameState.frame * 0.4) * 3;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.5) * 2;

    canvas.save();
    canvas.translate(d.x, d.y);

    final bodyColor = e.body;
    final accentColor = e.accent;

    // Legs
    canvas.drawRect(Rect.fromLTWH(w * 0.35, h - 6 + legPhase, 4, 6),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.35, h - 6 + legPhase, 4, 6),
        Colors.black, 1);

    canvas.drawRect(Rect.fromLTWH(w * 0.5, h - 6 - legPhase, 4, 6),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.5, h - 6 - legPhase, 4, 6),
        Colors.black, 1);

    // Body
    canvas.drawRect(Rect.fromLTWH(w * 0.3, h * 0.35, w * 0.35, h * 0.45),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.3, h * 0.35, w * 0.35, h * 0.45),
        Colors.black,
        1.5);
    _drawLegoStuds(canvas, Rect.fromLTWH(w * 0.3, h * 0.35, w * 0.35, h * 0.45),
        bodyColor, 3);

    // Head
    canvas.drawRect(Rect.fromLTWH(w * 0.42, h * 0.05, w * 0.25, h * 0.35),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.42, h * 0.05, w * 0.25, h * 0.35),
        Colors.black,
        1.5);

    // Arms
    canvas.drawRect(Rect.fromLTWH(w * 0.25 + armSwing, h * 0.42, 4, 12),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas,
        Rect.fromLTWH(w * 0.25 + armSwing, h * 0.42, 4, 12), Colors.black, 0.8);

    canvas.drawRect(Rect.fromLTWH(w * 0.68 - armSwing, h * 0.42, 4, 12),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas,
        Rect.fromLTWH(w * 0.68 - armSwing, h * 0.42, 4, 12), Colors.black, 0.8);

    // Eyes
    canvas.drawRect(
        Rect.fromLTWH(w * 0.52, h * 0.15, 3, 3), Paint()..color = Colors.white);
    canvas.drawRect(
        Rect.fromLTWH(w * 0.62, h * 0.15, 3, 3), Paint()..color = Colors.white);

    // Mouth
    canvas.drawRect(
        Rect.fromLTWH(w * 0.52, h * 0.28, 8, 1), Paint()..color = Colors.black);

    canvas.restore();
  }

  static void drawBipedLEGO(
      Canvas canvas, dynamic gameState, Era e, double w, double h) {
    final d = gameState.dino;
    final armSwing = sin(gameState.frame * 0.35) * 2;
    final legPhase = d.jumping ? 0.0 : sin(gameState.frame * 0.5) * 2;

    canvas.save();
    canvas.translate(d.x, d.y);

    final bodyColor = e.body;
    final accentColor = e.accent;

    // Legs
    canvas.drawRect(Rect.fromLTWH(w * 0.35, h - 6 + legPhase, 4, 6),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.35, h - 6 + legPhase, 4, 6),
        Colors.black, 1);

    canvas.drawRect(Rect.fromLTWH(w * 0.5, h - 6 - legPhase, 4, 6),
        Paint()..color = accentColor);
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.5, h - 6 - legPhase, 4, 6),
        Colors.black, 1);

    // Torso
    canvas.drawRect(Rect.fromLTWH(w * 0.32, h * 0.35, w * 0.32, h * 0.45),
        Paint()..color = bodyColor);
    _drawLegoOutline(
        canvas,
        Rect.fromLTWH(w * 0.32, h * 0.35, w * 0.32, h * 0.45),
        Colors.black,
        1.5);
    _drawLegoStuds(canvas,
        Rect.fromLTWH(w * 0.32, h * 0.35, w * 0.32, h * 0.45), bodyColor, 2);

    // Head - skin tone
    canvas.drawRect(Rect.fromLTWH(w * 0.4, h * 0.05, w * 0.2, h * 0.32),
        Paint()..color = const Color(0xFFF4A460));
    _drawLegoOutline(canvas,
        Rect.fromLTWH(w * 0.4, h * 0.05, w * 0.2, h * 0.32), Colors.black, 1.5);

    // Arms
    canvas.drawRect(Rect.fromLTWH(w * 0.28 + armSwing, h * 0.4, 3, 10),
        Paint()..color = const Color(0xFFF4A460));
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.28 + armSwing, h * 0.4, 3, 10),
        Colors.black, 0.8);

    canvas.drawRect(Rect.fromLTWH(w * 0.68 - armSwing, h * 0.4, 3, 10),
        Paint()..color = const Color(0xFFF4A460));
    _drawLegoOutline(canvas, Rect.fromLTWH(w * 0.68 - armSwing, h * 0.4, 3, 10),
        Colors.black, 0.8);

    // Eyes
    canvas.drawCircle(
        Offset(w * 0.47, h * 0.15), 1.5, Paint()..color = Colors.black);
    canvas.drawCircle(
        Offset(w * 0.57, h * 0.15), 1.5, Paint()..color = Colors.black);

    // Mouth
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.52, h * 0.25), width: 4, height: 3),
      0,
      pi,
      false,
      Paint()
        ..color = Colors.black
        ..strokeWidth = 0.5
        ..style = PaintingStyle.stroke,
    );

    canvas.restore();
  }
}
