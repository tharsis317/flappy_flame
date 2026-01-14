import 'package:flame/components.dart';

class GameConfig {
  // ✅ Resolución lógica (virtual). Flame escalará a cualquier pantalla.
  // Elegimos un ratio tipo flappy (9:16 aprox).
  static const double worldWidth = 360;
  static const double worldHeight = 640;

  static Vector2 get worldSize => Vector2(worldWidth, worldHeight);

  // ✅ Piso/suelo (en unidades del mundo)
  static const double groundHeight = 112;

  // ✅ Bird
  static const double birdSize = 34; // tamaño visual del sprite
  static const double birdX = 90;    // posición X fija (tipo flappy)
  static const double gravity = 900; // px/s^2 (tunea)
  static const double flapVelocity = -320; // salto (negativo sube)

  // ✅ Pipes
  static const double pipeWidth = 70;
  static const double pipeSpeed = 140; // px/s (mundo se mueve a la izquierda)
  static const double pipeGap = 150;   // espacio entre pipes
  static const double pipeSpawnInterval = 1.35; // segundos

  // ✅ Score UI
  static const double scoreFontSize = 36;
}
