class Obstacle {
  double x;
  final double y;
  final double w;
  final double h;
  final String kind;
  final bool dbl;
  Obstacle(
      {required this.x,
      required this.y,
      required this.w,
      required this.h,
      required this.kind,
      required this.dbl});
}

class Dino {
  double x = 50;
  double y = 0;
  double w = 34;
  double h = 42;
  double vy = 0;
  bool jumping = false;
}
