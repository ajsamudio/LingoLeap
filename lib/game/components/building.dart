import 'dart:math';
import 'package:flame/components.dart';
import '../../models/word.dart';
import '../lingo_leap_game.dart';
import 'window.dart';

class Building extends PositionComponent with HasGameRef<LingoLeapGame> {
  final Word word;
  final double speed;
  final bool isFixed;
  bool _hasPassed = false;

  Building({
    required this.word,
    required this.speed,
    required this.isFixed,
  });

  @override
  Future<void> onLoad() async {
    // A building is a vertical facade with 3 windows
    size = Vector2(100, gameRef.size.y);
    position = Vector2(gameRef.size.x, 0);

    final random = Random();
    int correctIndex = random.nextInt(3);
    
    List<String> options = List.from(word.distractors);
    options.shuffle();
    
    String correctAnswer = gameRef.wordManager.useSynonyms ? word.esSynonym : word.esPrimary;

    for (int i = 0; i < 3; i++) {
      double yPos;
      if (isFixed) {
        yPos = (gameRef.size.y / 4) * (i + 1);
      } else {
        // Variable gaps: shift heights slightly
        yPos = (gameRef.size.y / 4) * (i + 1) + (random.nextDouble() * 40 - 20);
      }

      String text;
      bool isCorrect;
      
      if (i == correctIndex) {
        text = correctAnswer;
        isCorrect = true;
      } else {
        text = options.isNotEmpty ? options.removeLast() : "???";
        isCorrect = false;
      }

      add(Window(
        text: text,
        isCorrect: isCorrect,
        yPos: yPos,
        word: word,
      ));
    }
  }

  @override
  void update(double dt) {
    if (gameRef.isPaused) return;
    position.x -= speed * dt;
    
    // Notify game when building passes the player (around x = 100-200)
    if (!_hasPassed && position.x < 100) {
      _hasPassed = true;
      gameRef.onBuildingPassed(word);
    }
    
    if (position.x + size.x < 0) {
      removeFromParent();
    }
  }
}
