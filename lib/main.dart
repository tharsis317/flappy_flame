import 'package:flame/game.dart';
import 'package:flame/flame.dart';
import 'package:flutter/material.dart';

import 'game/flappy_game.dart';
import 'ui/overlays.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Opcional pero típico en juegos
  await Flame.device.fullScreen();
  await Flame.device.setPortrait();

  final game = FlappyGame();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GameWidget<FlappyGame>(
          game: game,

          // ✅ Overlays Flutter (Ready y GameOver)
          overlayBuilderMap: {
            'ready': (_, g) => ReadyOverlay(game: g),
            'gameOver': (_, g) => GameOverOverlay(game: g),
          },
          initialActiveOverlays: const ['ready'],
        ),
      ),
    ),
  );
}
