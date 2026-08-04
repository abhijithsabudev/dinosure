import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/era.dart';
import '../game.dart';

class BackdropComponent extends PositionComponent {
  final DinosureGame gameState;

  BackdropComponent({required this.gameState})
      : super(size: Vector2(DinosureGame.gameWidth, DinosureGame.gameHeight));

  @override
  void render(Canvas canvas) {
    final era = gameState.era;
    final W = DinosureGame.gameWidth;
    final H = DinosureGame.gameHeight;
    final groundY = gameState.groundY;

    // Draw sky with gradient
    final skyRect = Rect.fromLTWH(0, 0, W, groundY);
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [era.sky, era.skyLow],
      ).createShader(skyRect);
    canvas.drawRect(skyRect, skyPaint);

    // Draw background elements based on era
    if (era.bg != 'ocean') {
      _drawHills(canvas, era, groundY);
      _drawClouds(canvas, era);
    }

    // Draw era-specific backgrounds
    switch (era.bg) {
      case 'volcano':
        _drawVolcano(canvas, era, groundY);
        break;
      case 'waves':
        _drawWaves(canvas, era, groundY);
        break;
      case 'ocean':
        _drawOcean(canvas, era, groundY);
        break;
    }

    // Draw ground
    final groundPaint = Paint()..color = era.ground;
    canvas.drawRect(Rect.fromLTWH(0, groundY, W, H - groundY), groundPaint);

    // Draw ground line
    final linePaint = Paint()
      ..color = era.groundLine
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, groundY), Offset(W, groundY), linePaint);

    // Draw ground bumps
    final bumpPaint = Paint()..color = era.groundLine.withOpacity(0.3);
    for (int i = 0; i < gameState.groundBumpX.length; i++) {
      canvas.drawCircle(
        Offset(gameState.groundBumpX[i], groundY),
        gameState.groundBumpSize[i],
        bumpPaint,
      );
    }
  }

  void _drawHills(Canvas canvas, Era e, double groundY) {
    final hillPaint = Paint()..color = Colors.black.withOpacity(0.06);
    for (int i = 0; i < gameState.farHillX.length; i++) {
      canvas.drawArc(
        Rect.fromCircle(
          center: Offset(gameState.farHillX[i], groundY + 10),
          radius: gameState.farHillR[i],
        ),
        pi,
        pi,
        true,
        hillPaint,
      );
    }
  }

  void _drawClouds(Canvas canvas, Era e) {
    final cloudColor = e.bg == 'industrial'
        ? const Color(0x805A5A55)
        : const Color(0xB3FFFFFF);
    final cloudPaint = Paint()..color = cloudColor;

    for (int i = 0; i < gameState.clouds.length; i++) {
      final c = gameState.clouds[i];
      final cw = gameState.cloudW[i];
      canvas.drawOval(
        Rect.fromCenter(center: c, width: cw * 2, height: cw * 0.8),
        cloudPaint,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(c.dx + cw * 0.5, c.dy - 5),
          width: cw * 1.2,
          height: cw * 0.6,
        ),
        cloudPaint,
      );
    }
  }

  void _drawVolcano(Canvas canvas, Era e, double groundY) {
    final vp = Paint()..color = e.obstacle2;
    final path = Path()
      ..moveTo(370, groundY)
      ..lineTo(430, groundY - 95)
      ..lineTo(490, groundY)
      ..close();
    canvas.drawPath(path, vp);

    final glow = 4 + sin(gameState.frame * 0.15) * 2;
    canvas.drawCircle(
      Offset(430, groundY - 93),
      glow,
      Paint()..color = const Color(0xFFEF9F27),
    );

    for (int i = 0; i < 3; i++) {
      final ey = groundY - 100 - ((gameState.frame * 1.5 + i * 20) % 90);
      final a = (1 - (groundY - 100 - ey) / 90).clamp(0.0, 1.0);
      canvas.drawCircle(
        Offset(430 + sin((gameState.frame + i * 30) * 0.05) * 10, ey),
        2,
        Paint()..color = const Color(0xFFEF9F27).withOpacity(a),
      );
    }
  }

  void _drawWaves(Canvas canvas, Era e, double groundY) {
    final wp = Paint()
      ..color = e.obstacle2
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final path = Path();
    const double W = DinosureGame.gameWidth;

    for (double wx = 0; wx < W; wx += 20) {
      final y1 = groundY - 6 + sin((wx + gameState.frame * 2) * 0.05) * 3;
      final y2 = groundY - 6 + sin((wx + 10 + gameState.frame * 2) * 0.05) * 3;
      path.moveTo(wx, y1);
      path.lineTo(wx + 10, y2);
    }
    canvas.drawPath(path, wp);
  }

  void _drawOcean(Canvas canvas, Era e, double groundY) {
    for (int wl = 0; wl < 3; wl++) {
      final wp = Paint()
        ..color = Colors.white.withOpacity(0.15 + wl * 0.05)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;
      final path = Path();
      bool first = true;
      const double W = DinosureGame.gameWidth;

      for (double ox = 0; ox < W; ox += 24) {
        final oy =
            40 + wl * 40 + sin((ox + gameState.frame * 2 + wl * 40) * 0.04) * 6;
        if (first) {
          path.moveTo(ox, oy);
          first = false;
        } else {
          path.lineTo(ox, oy);
        }
      }
      canvas.drawPath(path, wp);
    }
  }
}
