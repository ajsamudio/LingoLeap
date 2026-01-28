import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame_audio/flame_audio.dart';
import '../lingo_leap_game.dart';

class Player extends SpriteComponent with HasGameRef<LingoLeapGame>, CollisionCallbacks {
  static const double gravity = 1000.0;
  static const double jumpForce = -400.0;
  double velocity = 0.0;

  Player() : super(size: Vector2(50, 50), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    // Placeholder sprite - in a real game we'd use a pixel art asset
    sprite = await gameRef.loadSprite('player_placeholder.png');
    position = Vector2(gameRef.size.x / 4, gameRef.size.y / 2);
    add(RectangleHitbox());
  }

  void jump() {
    velocity = jumpForce;
    _playAudio('jump.wav');
  }

  void _playAudio(String fileName) {
    try {
      FlameAudio.play(fileName);
    } catch (e) {
      // Audio handle
    }
  }

  void reset() {
    position = Vector2(gameRef.size.x / 4, gameRef.size.y / 2);
    velocity = 0;
  }

  @override
  void update(double dt) {
    if (gameRef.isPaused) return;

    velocity += gravity * dt;
    position.y += velocity * dt;

    // Boundary checks
    if (position.y < 0) {
      position.y = 0;
      velocity = 0;
    }
    if (position.y > gameRef.size.y) {
      gameRef.onCollision();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    // Collision logic handled by the other components (Window/Wall)
  }
}
