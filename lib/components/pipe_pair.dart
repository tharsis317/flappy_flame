import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../config/game_config.dart';
import '../game/flappy_game.dart';

class PipePair extends PositionComponent with HasGameRef<FlappyGame> {
  final Sprite pipeSprite;
  final double speed;
  bool _scored = false;

  PipePair({
    required this.pipeSprite,
    required this.speed,
  }) : super(anchor: Anchor.topLeft);

  @override
  Future<void> onLoad() async {
    final rand = Random();

    // Zona jugable (quitando el suelo)
    final playableHeight = GameConfig.worldHeight - GameConfig.groundHeight;

    // Altura del pipe superior (random)
    final minTop = 60.0;
    final maxTop = playableHeight - GameConfig.pipeGap - 60.0;
    final topHeight =
        (minTop + rand.nextDouble() * (maxTop - minTop)).clamp(minTop, maxTop);

    final bottomY = topHeight + GameConfig.pipeGap;
    final bottomHeight = playableHeight - bottomY;

    // ⚠️ Pixel art: sin suavizado
    final p = Paint()..filterQuality = FilterQuality.none;

    // Pipe superior (invertido)
    // final topPipe = SpriteComponent(
    //   sprite: pipeSprite,
    //   size: Vector2(GameConfig.pipeWidth, topHeight),
    //   position: Vector2.zero(),
    //   anchor: Anchor.bottomLeft,
    //   paint: p,
    // )
    //   ..y = topHeight
    // ..scale = Vector2(1, -1);
// Pipe superior (invertido) ✅ AHORA llega hasta el top (y=0)
    final topPipe = SpriteComponent(
      sprite: pipeSprite,
      size: Vector2(GameConfig.pipeWidth, topHeight),
      position: Vector2(0, topHeight), // <- clave
      anchor: Anchor.topLeft, // <- clave
      paint: p,
    )..scale = Vector2(1, -1);
    
    // Pipe inferior
    final bottomPipe = SpriteComponent(
      sprite: pipeSprite,
      size: Vector2(GameConfig.pipeWidth, bottomHeight),
      position: Vector2(0, bottomY),
      anchor: Anchor.topLeft,
      paint: p,
    );

    // Hitboxes
    topPipe.add(RectangleHitbox());
    bottomPipe.add(RectangleHitbox());

    addAll([topPipe, bottomPipe]);
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!gameRef.isPlaying) return;

    x -= speed * dt;

    // ✅ Score: cuando el pipe ya pasó al pájaro (su x quedó atrás)
    final birdX = gameRef.bird.x;
    if (!_scored && (x + GameConfig.pipeWidth) < birdX) {
      _scored = true;
      gameRef.addScore();
      // TODO(audio): FlameAudio.play('sfx/score.wav');
    }

    // ✅ Destruir cuando sale de pantalla
    if (x < -GameConfig.pipeWidth - 10) {
      removeFromParent();
    }
  }
}
