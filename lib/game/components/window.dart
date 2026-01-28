import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:flame_audio/flame_audio.dart';
import '../../models/word.dart';
import '../lingo_leap_game.dart';
import 'player.dart';

class Window extends PositionComponent with HasGameRef<LingoLeapGame>, CollisionCallbacks {
  final String text;
  final bool isCorrect;
  final double yPos;
  final Word word;

  Window({
    required this.text,
    required this.isCorrect,
    required this.yPos,
    required this.word,
  }) : super(size: Vector2(80, 80), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    position = Vector2(50, yPos);
    
    // Window visual
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = Colors.blue.withOpacity(0.5)..style = PaintingStyle.fill,
    ));
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 2,
    ));

    // Text Label
    add(TextComponent(
      text: text,
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      anchor: Anchor.center,
      position: size / 2,
    ));

    add(RectangleHitbox());
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is Player) {
      if (isCorrect) {
        _playAudio('success.wav');
        gameRef.onSuccess();
        removeFromParent(); // Success!
      } else {
        _playAudio('collision.wav');
        gameRef.collidedWord = word;
        gameRef.onCollision();
      }
    }
    super.onCollisionStart(intersectionPoints, other);
  }

  void _playAudio(String fileName) {
    try {
      FlameAudio.play(fileName);
    } catch (e) {
      // Audio handle
    }
  }
}
