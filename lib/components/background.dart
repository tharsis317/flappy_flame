import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class ScrollingBackground extends PositionComponent {
  final Sprite sprite;
  final double speed;

  late final SpriteComponent _a;
  late final SpriteComponent _b;

  ScrollingBackground({
    required this.sprite,
    required this.speed,
    required Vector2 size,
  }) : super(size: size);

  @override
  Future<void> onLoad() async {
    // ⚠️ Pixel art: evita suavizado
    final p = Paint()..filterQuality = FilterQuality.none;

    _a = SpriteComponent(sprite: sprite, size: size, paint: p);
    _b = SpriteComponent(sprite: sprite, size: size, position: Vector2(size.x, 0), paint: p);

    addAll([_a, _b]);
  }

  @override
  void update(double dt) {
    super.update(dt);

    _a.x -= speed * dt;
    _b.x -= speed * dt;

    // Si sale completamente por la izquierda, lo mandamos a la derecha del otro
    if (_a.x <= -size.x) _a.x = _b.x + size.x;
    if (_b.x <= -size.x) _b.x = _a.x + size.x;
  }
}
