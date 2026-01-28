import 'package:flutter/material.dart';
import '../game/lingo_leap_game.dart';

class LearningCard extends StatelessWidget {
  final LingoLeapGame game;

  const LearningCard({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    // In a real app, we'd get the current word from the game state
    // For now, let's assume we can access it
    return Center(
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "¡Thud!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 20),
            const Text(
              "Oops! That wasn't right.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 10),
            const Text(
              "Remember:",
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 5),
            Text(
              "English: ${game.collidedWord?.en ?? '???'}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Spanish: ${game.collidedWord?.esPrimary ?? '???'} / ${game.collidedWord?.esSynonym ?? '???'}",
              style: const TextStyle(fontSize: 18, color: Colors.green),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    game.resumeGame();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                  child: const Text("¡Entendido!"),
                ),
                TextButton(
                  onPressed: () {
                    game.restartGame();
                  },
                  child: const Text("Restart Game", style: TextStyle(color: Colors.grey)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
