import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import '../config/game_config.dart';
import '../game/flappy_game.dart';

class Bird extends SpriteAnimationComponent
    with CollisionCallbacks, HasGameRef<FlappyGame> {
  double vy = 0; // velocidad vertical

  Bird({required SpriteAnimation animation})
      : super(
          animation: animation,
          size: Vector2.all(GameConfig.birdSize),
          position: Vector2(GameConfig.birdX, GameConfig.worldHeight * 0.45),
          anchor: Anchor.center,
        );

  @override
  Future<void> onLoad() async {
    // ✅ Hitbox (círculo se siente más “justo” en flappy)
    add(CircleHitbox());

    // ⚠️ Pixel art: evita blur en el sprite
    paint.filterQuality = FilterQuality.none;
  }

  void flap() {
    vy = GameConfig.flapVelocity;
    // TODO(audio): FlameAudio.play('sfx/flap.wav');
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!gameRef.isPlaying) return;

    // ✅ Física simple
    vy += GameConfig.gravity * dt;
    y += vy * dt;

    // Pequeña rotación visual (opcional, tipo flappy)
    angle = (vy / 900).clamp(-0.6, 1.0);

    // Evitar que suba demasiado
    if (y < 0) {
      y = 0;
      vy = 0;
    }
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    // Si chocó con algo sólido → game over
    if (gameRef.isPlaying) {
      gameRef.gameOver();
    }
  }

//para la verions actualizada de flame
  // // Por si luego quieres input directo en el Bird (no lo usamos ahora)
  // @override
  // void onTapDown(TapDownEvent event) {
  //   super.onTapDown(event);
  // }
}
