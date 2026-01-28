# LingoLeap: Urban Flyer

A vertical 2D language-runner where players navigate through a city via translation-gated windows.

## Features
- **Learning-Pause Loop**: Incorrect answers trigger a learning card that freezes the game until acknowledged.
- **Dynamic Difficulty**: 5 Tiers of vocabulary, from basic nouns to complex phrases.
- **Recursive Logic**: Switches between primary and synonym word banks upon completing a full cycle.
- **Physics Toggles**: Choose between "Fixed Gaps" and "Variable Gaps" for added difficulty.
- **8-bit SFX**: Integrated audio triggers for jump, success, and collisions.

## Technical Details
- **Engine**: Flame (Flutter)
- **Persistence**: Hive (Local storage)
- **Platform**: iOS, Android, Web

## How to Run
1. Ensure you have Flutter installed.
2. Run `flutter pub get`.
3. Add your SFX files (jump.wav, success.wav, collision.wav) to `assets/audio/`.
4. Run `flutter run`.

## Folder Structure
- `lib/game/`: Flame engine components and logic.
- `lib/models/`: Data models for words.
- `lib/screens/`: UI screens and overlays.
- `assets/data/`: Word bank JSON.
- `assets/images/`: Pixel art sprites and parallax backgrounds.
