# 🎯 Project Vision: LingoLeap: Urban Flyer

> **Role**: Senior Product Engineer  
> **Goal**: A vertical 2D language-runner where players navigate through a city via translation-gated windows, using a "Learning-Pause" loop to reinforce vocabulary.

---

## 🕹️ Key User Flow

1.  **Action**: User controls a Spanish-themed sprite using **taps** or **Spacebar** to maintain altitude in a vertical city corridor.
2.  **System**: Spawns a 3-window building facade. Pulls words from the Master JSON (using `es_primary` for the first loop and `es_synonym` for subsequent loops).
3.  **Result**: 
    - **Correct Window**: "Ding!" + Point.
    - **Wrong Window/Wall**: "Thud!" + Learning Card Popup.
    - **Pause**: Game freezes until user taps "¡Entendido!" (Got it!), resetting speed to baseline.

---

## 🚀 Must-Have Features

### 1. Dynamic Difficulty Settings
- **Tier Selector**: Tiers 1–5 (Nouns to Complex Phrases).
- **Physics Toggle**: 
    - **Fixed Gaps**: Windows stay in set lanes.
    - **Variable Gaps**: Windows shift heights.

### 2. Recursive Word Logic
- Memory-efficient pointer that switches between primary and synonym word banks upon completing a Tier 5 loop.

### 3. SFX Controller
- Low-latency 8-bit audio triggers for jump, success, and collision. Satisfying but non-distracting.

### 4. Visual Style
- 2D Pixel-Art Cityscape.
- Vertical (9:16) orientation.
- Clean, high-contrast text on windows.
- Parallax background layers for depth.

---

## 🛠️ Technical Specifications

- **Platform**: Flutter (Flame Engine). Supports iOS, Android, and Web.
- **Persistence**: Hive (Local) for High Scores and progress; Firebase ready.
- **Asset Management**: Sprite Batching and Pre-loaded Audio Cache for performance.

---

## 📊 Suggested Data Schema
```json
[
  {
    "id": 1,
    "tier": 1,
    "en": "The Car",
    "es_primary": "El coche",
    "es_synonym": "El auto",
    "distractors": ["El camino", "La casa"]
  }
]
```
