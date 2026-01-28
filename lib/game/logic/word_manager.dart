import 'dart:convert';
import 'package:flutter/services.dart';
import '../../models/word.dart';

class WordManager {
  List<Word> allWords = [];
  int currentTier = 1;
  bool useSynonyms = false;
  int currentIndex = 0;

  Future<void> loadWords() async {
    final String response = await rootBundle.loadString('assets/data/words.json');
    final data = await json.decode(response);
    allWords = (data as List).map((i) => Word.fromJson(i)).toList();
  }

  List<Word> getWordsForTier(int tier) {
    return allWords.where((w) => w.tier == tier).toList();
  }

  Word? getNextWord() {
    List<Word> tierWords = getWordsForTier(currentTier);
    if (tierWords.isEmpty) return null;

    if (currentIndex >= tierWords.length) {
      // Loop or increment tier
      if (currentTier < 5) {
        currentTier++;
        currentIndex = 0;
        return getNextWord();
      } else {
        // Completed Tier 5
        currentTier = 1;
        currentIndex = 0;
        useSynonyms = !useSynonyms; // Toggle synonym usage for next loop
        return getNextWord();
      }
    }

    return tierWords[currentIndex++];
  }

  void reset(int tier) {
    currentTier = tier;
    currentIndex = 0;
    // useSynonyms persists based on the user's progress through tiers
  }
}
