import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';

import '../config/game_config.dart';
import '../components/background.dart';
import '../components/bird.dart';
import '../components/ground.dart';
import '../components/pipe_pair.dart';

import 'package:flutter/material.dart';

enum GameState { ready, playing, gameOver }

class FlappyGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  GameState state = GameState.ready;

  int score = 0;

  late final Bird bird;
  late final TextComponent scoreText;

  late Sprite _bgSprite;
  late Sprite _groundSprite;
  late Sprite _pipeSprite;

  TimerComponent? _pipeTimer;

  bool get isPlaying => state == GameState.playing;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // ✅ Escalado automático para cualquier pantalla:
    // Mantiene resolución fija y agrega “barras” si el ratio no calza.
    
    // camera.viewport = FixedResolutionViewport(GameConfig.worldSize);//version actualizada de flame
    camera.viewport = FixedResolutionViewport(resolution: GameConfig.worldSize);

    // (Esto es exactamente lo recomendado por la doc de Flame para cámara/viewport)
    // :contentReference[oaicite:2]{index=2}

    // Cargar sprites
    _bgSprite = await loadSprite('background/bg.png');
    _groundSprite = await loadSprite('ground/ground.png');
    _pipeSprite = await loadSprite('pipes/pipe.png');

    // Background (parallax simple con 2 sprites)
    add(
      ScrollingBackground(
        sprite: _bgSprite,
        speed: GameConfig.pipeSpeed * 0.35, // más lento para efecto profundidad
        size: Vector2(GameConfig.worldWidth, GameConfig.worldHeight),
      ),
    );

    // Ground
    add(
      Ground(
        sprite: _groundSprite,
        speed: GameConfig.pipeSpeed,
        size: Vector2(GameConfig.worldWidth, GameConfig.groundHeight),
        position: Vector2(0, GameConfig.worldHeight - GameConfig.groundHeight),
      ),
    );

    // Bird (animación 3 frames)
    final anim = await _loadBirdAnimation();
    bird = Bird(animation: anim);
    add(bird);

    // Score UI (texto)
    scoreText = TextComponent(
      text: '0',
      position: Vector2(GameConfig.worldWidth / 2, 40),
      anchor: Anchor.topCenter,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: GameConfig.scoreFontSize,
          fontWeight: FontWeight.w900,
          color: Color(0xFFFFFFFF),
        ),
      ),
    );
    add(scoreText);

    // Estado inicial
    overlays.add('ready');
  }

  Future<SpriteAnimation> _loadBirdAnimation() async {
    final img0 = await images.load('bird/bird_0.png');
    final img1 = await images.load('bird/bird_1.png');
    final img2 = await images.load('bird/bird_2.png');

    final sprites = [
      Sprite(img0),
      Sprite(img1),
      Sprite(img2),
      Sprite(img1), // vuelve al medio para animación suave
    ];

    return SpriteAnimation.spriteList(
      sprites,
      stepTime: 0.08,
    );
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    // ✅ Tap en Ready: arranca y salta
    if (state == GameState.ready) {
      startGame();
      bird.flap();
      return;
    }

    // ✅ Tap en Playing: solo salta
    if (state == GameState.playing) {
      bird.flap();
    }
  }

  void startGame() {
    state = GameState.playing;
    overlays.remove('ready');
    overlays.remove('gameOver');

    // Timer que spawnea pipes constantemente
    _pipeTimer?.removeFromParent();
    _pipeTimer = TimerComponent(
      period: GameConfig.pipeSpawnInterval,
      repeat: true,
      onTick: _spawnPipe,
    );
    add(_pipeTimer!);

    // Spawnear el primer pipe inmediato
    _spawnPipe();
  }

  void _spawnPipe() {
    if (!isPlaying) return;

    final pipe = PipePair(
      pipeSprite: _pipeSprite,
      speed: GameConfig.pipeSpeed,
    )..position = Vector2(GameConfig.worldWidth + 10, 0);

    add(pipe);
  }

  void addScore() {
    score += 1;
    scoreText.text = '$score';
  }

  void gameOver() {
    if (state == GameState.gameOver) return;

    state = GameState.gameOver;
    overlays.add('gameOver');

    // Detener spawn
    _pipeTimer?.removeFromParent();
    _pipeTimer = null;

    // TODO(audio): hit + die
    // FlameAudio.play('sfx/hit.wav');
    // FlameAudio.play('sfx/die.wav');
  }

  void resetGame() {
    // Reset variables
    score = 0;
    scoreText.text = '0';
    state = GameState.ready;

    // Limpiar pipes existentes (dejamos bg/ground/bird/score)
    children
        .whereType<PipePair>()
        .toList()
        .forEach((p) => p.removeFromParent());

    // Reset bird
    bird.position = Vector2(GameConfig.birdX, GameConfig.worldHeight * 0.45);
    bird.vy = 0;
    bird.angle = 0;

    overlays.remove('gameOver');
    overlays.add('ready');
  }
}
