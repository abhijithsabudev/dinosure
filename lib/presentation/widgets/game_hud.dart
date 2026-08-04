import 'package:flutter/material.dart';
import '../../domain/entities/era.dart';
import '../../config/theme.dart';

class GameHud extends StatelessWidget {
  final double score;
  final double bestScore;
  final int earthNumber;
  final Era era;

  const GameHud({
    super.key,
    required this.score,
    required this.bestScore,
    required this.earthNumber,
    required this.era,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Score: ${(score / 5).floor()}', style: AppTheme.hudLabelStyle),
          Text('Earth $earthNumber', style: AppTheme.hudLabelStyle),
          Text('${era.name} — ${era.who}',
              style: AppTheme.hudLabelStyle.copyWith(color: era.accent)),
          Text('Best: ${(bestScore / 5).floor()}',
              style: AppTheme.hudValueStyle),
        ],
      ),
    );
  }
}
