import 'dart:math';
import 'package:flutter/material.dart';
import '../domain/entities/era.dart';
import '../models/game_objects.dart';
import '../utils/character_animations.dart';

class GamePainter extends CustomPainter {
  final gameState;
  GamePainter({required this.gameState});

  double get W => 600;
  double get H => 200;
  double get groundY => gameState.groundY;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / W;
    canvas.save();
    canvas.scale(scale, scale);
    canvas.clipRect(Rect.fromLTWH(0, 0, W, H));

    if (gameState.shake > 0.3) {
      final rnd = Random();
      canvas.translate((rnd.nextDouble() - 0.5) * gameState.shake,
          (rnd.nextDouble() - 0.5) * gameState.shake);
    }

    if (gameState.mode == 'transition' && gameState.currentEvent != null) {
      final ev = gameState.currentEvent;
      if (ev.type == 'asteroid') {
        _drawAsteroid(canvas, ev);
      } else if (ev.type == 'nuclear') {
        _drawNuclear(canvas, ev);
      } else {
        _drawGeneric(canvas, ev);
      }
    } else {
      _drawBackdrop(canvas, gameState.era);
      for (final o in gameState.obstacles) {
        _drawObstacle(canvas, o, gameState.era);
      }
      _drawCharacter(canvas, gameState.era);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) => true;

  void _drawBackdrop(Canvas canvas, Era e) {
    final skyRect = Rect.fromLTWH(0, 0, W, groundY);
    final skyPaint = Paint()
      ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [e.sky, e.skyLow]).createShader(skyRect);
    canvas.drawRect(skyRect, skyPaint);

    if (e.bg != 'ocean') {
      final hillPaint = Paint()..color = Colors.black.withOpacity(0.06);
      for (int i = 0; i < gameState.farHillX.length; i++) {
        canvas.drawArc(
          Rect.fromCircle(
              center: Offset(gameState.farHillX[i], groundY + 10),
              radius: gameState.farHillR[i]),
          pi,
          pi,
          true,
          hillPaint,
        );
      }
      final cloudColor = e.bg == 'industrial'
          ? const Color(0x805A5A55)
          : const Color(0xB3FFFFFF);
      final cloudPaint = Paint()..color = cloudColor;
      for (int i = 0; i < gameState.clouds.length; i++) {
        final c = gameState.clouds[i];
        final cw = gameState.cloudW[i];
        canvas.drawOval(
            Rect.fromCenter(center: c, width: cw * 2, height: cw * 0.8),
            cloudPaint);
        canvas.drawOval(
          Rect.fromCenter(
              center: Offset(c.dx + cw * 0.5, c.dy - 5),
              width: cw * 1.2,
              height: cw * 0.6),
          cloudPaint,
        );
      }
    }

    if (e.bg == 'volcano') {
      final vp = Paint()..color = e.obstacle2;
      final path = Path()
        ..moveTo(370, groundY)
        ..lineTo(430, groundY - 95)
        ..lineTo(490, groundY)
        ..close();
      canvas.drawPath(path, vp);
      final glow = 4 + sin(gameState.frame * 0.15) * 2;
      canvas.drawCircle(Offset(430, groundY - 93), glow,
          Paint()..color = const Color(0xFFEF9F27));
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

    if (e.bg == 'waves') {
      final wp = Paint()
        ..color = e.obstacle2
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;
      final path = Path();
      for (double wx = 0; wx < W; wx += 20) {
        final y1 = groundY - 6 + sin((wx + gameState.frame * 2) * 0.05) * 3;
        final y2 =
            groundY - 6 + sin((wx + 10 + gameState.frame * 2) * 0.05) * 3;
        path.moveTo(wx, y1);
        path.lineTo(wx + 10, y2);
      }
      canvas.drawPath(path, wp);
    }

    if (e.bg == 'ocean') {
      for (int wl = 0; wl < 3; wl++) {
        final wp = Paint()
          ..color = Colors.white.withOpacity(0.15 + wl * 0.05)
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke;
        final path = Path();
        bool first = true;
        for (double ox = 0; ox < W; ox += 24) {
          final oy = 40 +
              wl * 40 +
              sin((ox + gameState.frame * 2 + wl * 40) * 0.04) * 6;
          if (first) {
            path.moveTo(ox, oy);
            first = false;
          } else {
            path.lineTo(ox, oy);
          }
        }
        canvas.drawPath(path, wp);
      }
      final bp = Paint()..color = Colors.white.withOpacity(0.5);
      for (final b in gameState.bubbles) {
        canvas.drawCircle(b, 1.6, bp);
      }
    }

    if (e.bg == 'hills') {
      final hp = Paint()..color = const Color(0x3B3B6D11);
      for (int m = 0; m < 3; m++) {
        canvas.drawArc(
            Rect.fromCircle(center: Offset(100 + m * 220, groundY), radius: 45),
            pi,
            pi,
            true,
            hp);
      }
    }

    if (e.bg == 'desert') {
      final dp = Paint()..color = const Color(0x40BA7517);
      for (int d = 0; d < 3; d++) {
        canvas.drawArc(
            Rect.fromCircle(center: Offset(80 + d * 220, groundY), radius: 60),
            pi,
            pi,
            true,
            dp);
      }
      final shimmer = Paint()..color = Colors.white.withOpacity(0.3);
      for (int i = 0; i < gameState.ambient.length; i++) {
        final a = gameState.ambient[i];
        canvas.drawCircle(
            Offset(
                a.dx,
                groundY -
                    10 +
                    sin(gameState.ambientPhase[i] + gameState.frame * 0.05) *
                        4),
            1.2,
            shimmer);
      }
    }

    if (e.bg == 'forest') {
      final tp = Paint()..color = e.obstacle;
      for (int t = 0; t < 4; t++) {
        final tx = (40 + t * 150 - (gameState.frame * 0.4 % 150)).toDouble();
        canvas.drawRect(Rect.fromLTWH(tx, groundY - 60, 6.0, 60.0), tp);
        canvas.drawCircle(Offset(tx + 3, groundY - 65), 20, tp);
      }
      for (int i = 0; i < gameState.ambient.length; i++) {
        final a = gameState.ambient[i];
        final fl =
            (0.4 + sin(gameState.ambientPhase[i] + gameState.frame * 0.1) * 0.4)
                .clamp(0.0, 1.0);
        canvas.drawCircle(
            a, 1.5, Paint()..color = const Color(0xFFFAC775).withOpacity(fl));
      }
    }

    if (e.bg == 'industrial') {
      final sp = Paint()..color = const Color(0xFF444441);
      for (int s = 0; s < 3; s++) {
        final sx = 60.0 + s * 200;
        canvas.drawRect(Rect.fromLTWH(sx, groundY - 100, 14, 100), sp);
        for (int sm = 0; sm < 3; sm++) {
          final smy =
              groundY - 100 - ((gameState.frame + sm * 20 + s * 40) % 80);
          canvas.drawCircle(Offset(sx + 7, smy), (6 + sm).toDouble(),
              Paint()..color = Colors.black.withOpacity(0.3));
        }
      }
    }

    if (e.bg == 'city') {
      final bp = Paint()..color = const Color(0xFF888780);
      final widths = [40.0, 60.0, 30.0, 50.0, 35.0];
      double bx = 0;
      for (int bi = 0; bi < widths.length; bi++) {
        final bh = 50.0 + ((bi * 37) % 70);
        canvas.drawRect(
            Rect.fromLTWH(bx, groundY - bh, widths[bi] - 4, bh), bp);
        bx += widths[bi];
      }
      for (int a = 0; a < 6; a++) {
        final alpha =
            (0.3 + sin(gameState.frame * 0.05 + a) * 0.2).clamp(0.0, 1.0);
        canvas.drawRect(
          Rect.fromLTWH(20 + a * 90, groundY - 40, 4, 4),
          Paint()..color = const Color(0xFFFAC775).withOpacity(alpha),
        );
      }
    }

    canvas.drawRect(
        Rect.fromLTWH(0, groundY, W, H - groundY), Paint()..color = e.ground);
    canvas.drawLine(
        Offset(0, groundY),
        Offset(W, groundY),
        Paint()
          ..color = e.groundLine
          ..strokeWidth = 2);

    final bumpPaint = Paint()..color = e.groundLine.withOpacity(0.5);
    for (int i = 0; i < gameState.groundBumpX.length; i++) {
      canvas.drawCircle(Offset(gameState.groundBumpX[i], groundY + 6),
          gameState.groundBumpSize[i], bumpPaint);
    }

    final vgRect = Rect.fromLTWH(0, 0, W, H);
    final vgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.black.withOpacity(0.06),
          Colors.transparent,
          Colors.transparent,
          Colors.black.withOpacity(0.1),
        ],
        stops: const [0, 0.15, 0.9, 1],
      ).createShader(vgRect);
    canvas.drawRect(vgRect, vgPaint);
  }

  void _drawCharacter(Canvas canvas, Era e) {
    final d = gameState.dino;
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(d.x + d.w * 0.5, groundY + 3),
          width: d.w * 0.8,
          height: 6),
      Paint()..color = Colors.black.withOpacity(0.12),
    );
    switch (e.character) {
      case 'dino':
        CharacterAnimations.drawDinoEnhanced(canvas, gameState, e, d.w, d.h);
        break;
      case 'whale':
        CharacterAnimations.drawWhaleEnhanced(canvas, gameState, e, d.w, d.h);
        break;
      case 'rat':
        CharacterAnimations.drawRatEnhanced(canvas, gameState, e, d.w, d.h);
        break;
      case 'monkey':
        CharacterAnimations.drawMonkeyEnhanced(canvas, gameState, e, d.w, d.h);
        break;
      case 'human':
        CharacterAnimations.drawBipedEnhanced(canvas, gameState, e, d.w, d.h,
            hat: null, tie: false);
        break;
      case 'bulkyhuman':
        CharacterAnimations.drawBipedEnhanced(canvas, gameState, e, d.w, d.h,
            hat: 'hardhat', tie: false);
        break;
      case 'suit':
        CharacterAnimations.drawBipedEnhanced(canvas, gameState, e, d.w, d.h,
            hat: 'fedora', tie: true);
        break;
    }
  }

  // Old character drawing methods removed - using CharacterAnimations instead

  void _drawObstacle(Canvas canvas, Obstacle o, Era e) {
    canvas.save();
    canvas.translate(o.x, o.y);
    final p = Paint()..color = e.obstacle;
    final w = o.w, h = o.h;
    switch (o.kind) {
      case 'cactus':
        canvas.drawRect(Rect.fromLTWH(w * 0.3, 0, w * 0.4, h), p);
        canvas.drawRect(Rect.fromLTWH(0, h * 0.3, w * 0.3, h * 0.15), p);
        canvas.drawRect(Rect.fromLTWH(w * 0.7, h * 0.15, w * 0.3, h * 0.15), p);
        break;
      case 'palm':
        canvas.drawRect(Rect.fromLTWH(w * 0.4, h * 0.3, w * 0.2, h * 0.7), p);
        canvas.drawOval(
            Rect.fromCenter(
                center: Offset(w * 0.5, h * 0.2),
                width: w * 1.2,
                height: h * 0.36),
            Paint()..color = e.obstacle2);
        break;
      case 'coral':
        canvas.drawPath(
          Path()
            ..moveTo(0, h)
            ..lineTo(w * 0.2, h * 0.2)
            ..lineTo(w * 0.45, h * 0.5)
            ..lineTo(w * 0.6, h * 0.05)
            ..lineTo(w * 0.85, h * 0.4)
            ..lineTo(w, h)
            ..close(),
          p,
        );
        break;
      case 'tree':
        canvas.drawRect(Rect.fromLTWH(w * 0.4, h * 0.5, w * 0.2, h * 0.5),
            Paint()..color = const Color(0xFF4A1B0C));
        canvas.drawCircle(Offset(w * 0.5, h * 0.35), w * 0.5, p);
        break;
      case 'crate':
        canvas.drawRect(Rect.fromLTWH(0, 0, w, h), p);
        canvas.drawRect(
          Rect.fromLTWH(2, 2, w - 4, h - 4),
          Paint()
            ..color = e.obstacle2
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke,
        );
        break;
      case 'building':
        canvas.drawRect(Rect.fromLTWH(0, 0, w, h), p);
        final wp = Paint()..color = e.obstacle2;
        for (double wy = 4; wy < h - 4; wy += 8) {
          for (double wx = 3; wx < w - 4; wx += 7) {
            canvas.drawRect(Rect.fromLTWH(wx, wy, 3, 3), wp);
          }
        }
        break;
      default:
        canvas.drawPath(
          Path()
            ..moveTo(0, h)
            ..lineTo(w * 0.25, h * 0.2)
            ..lineTo(w * 0.6, h * 0.5)
            ..lineTo(w, h * 0.1)
            ..lineTo(w, h)
            ..close(),
          p,
        );
    }
    if (o.dbl) {
      canvas.translate(w + 8, 0);
      canvas.drawRect(Rect.fromLTWH(w * 0.3, h * 0.1, w * 0.4, h * 0.9), p);
    }
    canvas.restore();
  }

  void _caption(Canvas canvas, String text, double alpha,
      {double y = 100, Color color = Colors.white}) {
    final tp = TextPainter(
      text: TextSpan(
          text: text,
          style: TextStyle(
              color: color.withOpacity(alpha.clamp(0, 1)),
              fontSize: 15,
              fontWeight: FontWeight.w600)),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: W - 40);
    tp.paint(canvas, Offset((W - tp.width) / 2, y));
  }

  void _drawGeneric(Canvas canvas, EraEvent ev) {
    final t = (gameState.transTimer / 140).clamp(0.0, 1.0);
    canvas.drawRect(
        Rect.fromLTWH(0, 0, W, H), Paint()..color = const Color(0xFF0B0B0F));
    final a = 0.15 + sin(t * pi) * 0.1;
    canvas.drawRect(Rect.fromLTWH(0, 0, W, H),
        Paint()..color = ev.accent.withOpacity(a.clamp(0.0, 1.0)));
    for (int i = 0; i < 18; i++) {
      final px = (i * 53 + gameState.frame * 1.4) % W;
      final py = (i * 37 + gameState.frame * 0.8) % H;
      final pa =
          (0.15 + 0.15 * sin(gameState.frame * 0.05 + i)).clamp(0.0, 1.0);
      canvas.drawCircle(
          Offset(px, py), 1.6, Paint()..color = ev.accent.withOpacity(pa));
    }
    _caption(canvas, ev.caption, sin(t * pi) * 2.2, y: H / 2 - 8);
  }

  void _drawAsteroid(Canvas canvas, EraEvent ev) {
    final t = (gameState.transTimer / 170).clamp(0.0, 1.0);
    canvas.drawRect(Rect.fromLTWH(0, 0, W, groundY),
        Paint()..color = const Color(0xFF1C1010));
    canvas.drawRect(Rect.fromLTWH(0, groundY, W, H - groundY),
        Paint()..color = kEras[2].ground);
    if (t < 0.55) {
      final p = t / 0.55;
      final mx = W * (1 - p), my = p * groundY * 0.6;
      canvas.drawCircle(
          Offset(mx, my), 12, Paint()..color = const Color(0xFF993C1D));
      for (int i = 0; i < 5; i++) {
        final alpha = (0.5 - i * 0.08).clamp(0.0, 1.0);
        canvas.drawCircle(Offset(mx + i * 10, my - i * 7), (8 - i).toDouble(),
            Paint()..color = const Color(0xFF993C1D).withOpacity(alpha));
      }
    } else if (t < 0.7) {
      final alpha = (1 - (t - 0.55) / 0.15).toDouble();
      canvas.drawRect(Rect.fromLTWH(0, 0, W, H),
          Paint()..color = Colors.white.withOpacity(alpha.clamp(0.0, 1.0)));
    } else {
      final rp = ((t - 0.7) / 0.3).toDouble();
      canvas.drawCircle(Offset(W * 0.4, groundY), rp * 260,
          Paint()..color = const Color(0x99993C1D));
    }
    _caption(canvas, ev.caption, min(1, t * 2.5), y: 26);
  }

  void _drawNuclear(Canvas canvas, EraEvent ev) {
    final t = (gameState.transTimer / 170).clamp(0.0, 1.0);
    canvas.drawRect(
        Rect.fromLTWH(0, 0, W, groundY), Paint()..color = kEras[8].skyLow);
    canvas.drawRect(Rect.fromLTWH(0, groundY, W, H - groundY),
        Paint()..color = kEras[8].ground);
    if (t < 0.4) {
      final p = t / 0.4;
      canvas.drawCircle(Offset(W * 0.5, groundY * p), 5,
          Paint()..color = const Color(0xFF2C2C2A));
    } else if (t < 0.55) {
      final alpha = (1 - (t - 0.4) / 0.15).toDouble();
      canvas.drawRect(Rect.fromLTWH(0, 0, W, H),
          Paint()..color = Colors.white.withOpacity(alpha.clamp(0.0, 1.0)));
    } else {
      final cp = ((t - 0.55) / 0.45).toDouble();
      final cx = W * 0.5, baseY = groundY - cp * 70;
      canvas.drawRect(
        Rect.fromLTWH(cx - 6, groundY - cp * 90, 12, cp * 90),
        Paint()..color = const Color(0xD95A5A55),
      );
      final cloudPaint = Paint()..color = const Color(0xD95A5A55);
      canvas.drawCircle(
          Offset(cx, baseY - 20), (20 + cp * 22).toDouble(), cloudPaint);
      canvas.drawCircle(
          Offset(cx - 18, baseY - 5), (14 + cp * 12).toDouble(), cloudPaint);
      canvas.drawCircle(
          Offset(cx + 18, baseY - 5), (14 + cp * 12).toDouble(), cloudPaint);
    }
    _caption(canvas, ev.caption, min(1, t * 2.5), y: 26);
  }
}
