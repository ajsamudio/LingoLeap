import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame/timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'components/player.dart';
import 'components/building.dart';
import 'components/parallax_background.dart';
import 'logic/word_manager.dart';
import '../models/word.dart';

class LingoLeapGame extends FlameGame with TapCallbacks, HasCollisionDetection, KeyboardEvents {
  final WordManager wordManager = WordManager();
  late Player player;
  late ParallaxBackground background;
  bool isPaused = false;
  double speed = 200.0;
  final double baseSpeed = 200.0;
  
  // Game Settings
  int selectedTier = 1;
  bool fixedGaps = true;
  Word? currentWord;
  Word? collidedWord;
  final List<Word> incomingWords = [];
  
  int score = 0;
  int highScore = 0;
  late TextComponent wordDisplay;
  late TextComponent scoreDisplay;

  @override
  Future<void> onLoad() async {
    await wordManager.loadWords();
    wordManager.currentTier = selectedTier;

    background = ParallaxBackground();
    add(background);

    player = Player();
    add(player);

    // Master Word Display at the top
    wordDisplay = TextComponent(
      text: "WAITING...",
      textRenderer: TextPaint(
        style: TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
          shadows: [
            Shadow(color: Colors.blue.shade900, offset: const Vector2(2, 2).toOffset(), blurRadius: 4),
          ],
        ),
      ),
      anchor: Anchor.topCenter,
      position: Vector2(size.x / 2, 60),
    );
    add(wordDisplay);

    final targetLabel = TextComponent(
      text: "TRANSLATE:",
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 14,
          fontWeight: FontWeight.w300,
        ),
      ),
      anchor: Anchor.topCenter,
      position: Vector2(size.x / 2, 35),
    );
    add(targetLabel);

    // Score Display
    scoreDisplay = TextComponent(
      text: "Score: 0",
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.yellow,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      anchor: Anchor.topLeft,
      position: Vector2(20, 20),
    );
    add(scoreDisplay);

    // Initial building
    spawnBuilding();

    // Spawning timer
    spawnTimer = Timer(5.0, onTick: spawnBuilding, repeat: true);
    spawnTimer.start();
  }

  late Timer spawnTimer;

  void spawnBuilding() {
    if (isPaused) return;
    final word = wordManager.getNextWord();
    if (word != null) {
      incomingWords.add(word);
      updateDisplay();
      add(Building(word: word, speed: speed, isFixed: fixedGaps));
    }
  }

  void onBuildingPassed(Word passedWord) {
    if (incomingWords.isNotEmpty && incomingWords.first == passedWord) {
      incomingWords.removeAt(0);
      updateDisplay();
    }
  }

  void updateDisplay() {
    if (incomingWords.isNotEmpty) {
      currentWord = incomingWords.first;
      wordDisplay.text = currentWord!.en.toUpperCase();
    } else {
      currentWord = null;
      wordDisplay.text = "NEXT...";
    }
    scoreDisplay.text = "Score: $score  (HI: $highScore)";
  }

  @override
  void update(double dt) {
    if (isPaused) return;
    super.update(dt);
    spawnTimer.update(dt);
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (!isPaused) {
      player.jump();
    }
  }

  void onCollision() {
    pauseGame();
    // Show learning card via overlay
    overlays.add('LearningCard');
  }

  void onSuccess() {
    score += 10;
    if (score > highScore) {
      highScore = score;
    }
    updateDisplay();
    speed += 5; // Gradually increase speed
  }

  void pauseGame() {
    isPaused = true;
    speed = 0;
  }

  void resumeGame() {
    isPaused = false;
    speed = baseSpeed;
    player.reset();
    
    // Clear buildings nearby to prevent immediate re-collision
    children.whereType<Building>().forEach((b) {
      if (b.position.x < size.x / 2) {
        b.removeFromParent();
      }
    });

    overlays.remove('LearningCard');
  }

  void restartGame() {
    score = 0;
    speed = baseSpeed;
    incomingWords.clear();
    children.whereType<Building>().forEach((b) => b.removeFromParent());
    player.reset();
    updateDisplay();
    isPaused = false;
    spawnTimer.stop();
    spawnTimer.reset();
    spawnTimer.start();
    overlays.remove('LearningCard');
  }

  @override
  KeyEventResult onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.space) {
      if (!isPaused) {
        player.jump();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }
}
