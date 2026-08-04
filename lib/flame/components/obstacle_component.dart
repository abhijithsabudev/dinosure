import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game.dart';

class ObstacleComponent extends PositionComponent {
  final DinosureGame gameState;
  final String kind;
  final bool dbl;
  double width_inner;
  double height_inner;

  ObstacleComponent({
    required this.gameState,
    required double x,
    required double y,
    required double w,
    required double h,
    required this.kind,
    required this.dbl,
  })  : width_inner = w,
        height_inner = h,
        super(
          position: Vector2(x, y),
          size: Vector2(w, h),
        );

  @override
  void render(Canvas canvas) {
    final era = gameState.era;
    final paint = Paint()..color = era.obstacle;
    final paint2 = Paint()..color = era.obstacle2;

    // Draw single obstacle
    canvas.drawRect(
      Rect.fromLTWH(0, 0, width, height),
      paint,
    );

    // Draw accent pattern
    canvas.drawRect(
      Rect.fromLTWH(0, height * 0.5, width, height * 0.5),
      paint2,
    );

    // Draw double obstacle if applicable
    if (dbl) {
      const double gap = 8;
      canvas.drawRect(
        Rect.fromLTWH(width + gap, 0, width, height),
        paint,
      );
      canvas.drawRect(
        Rect.fromLTWH(width + gap, height * 0.5, width, height * 0.5),
        paint2,
      );
    }
  }
}
