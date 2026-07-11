# 2048 - Flutter Mobile Game App

This project presents a fully functional, custom‑styled recreation of the classic 2048 puzzle game, developed using Flutter and Dart. Beyond replicating the core mechanics, the application emphasizes clean architectural design, responsive animations, and a cohesive visual identity.

## Features
* **Classic 2048 Gameplay:** Implements the familiar swipe‑based tile merging system, challenging players to strategically combine matching tiles in pursuit of the 2048 block.
* **Custom UI/UX Design:** The interface includes a stylized intro screen featuring layered backgrounds, a start button, and dynamically outlined text. The aesthetic choices aim to modernize the original game while maintaining its recognizable feel.
* **Decoupled Animation Logic:** The game utilizes a three‑phase animation sequence (Slide → Merge Update → Spawn Delay) to prevent visual overlap and ensure smooth, readable transitions. This separation of concerns makes the animation logic easier to maintain and extend.
* **State Management:** Game state, scoring, and UI updates are handled efficiently to maintain performance and responsiveness across devices

## Technical Platform
* **Framework:** Flutter
* **Language:** Dart

## Getting Started

### Prerequisites
* Flutter SDK installed
* Android Studio (with an active emulator) or a physical device connected
* *(Windows Users)*: It’s recommended to whitelist both your global `.gradle` directory and the project folder in your antivirus software (e.g., Norton, Bitdefender, Windows Defender). This prevents build cache locking issues that can interrupt incremental builds.
### Installation
1. After cloning the file, fetch the Flutter dependencies:
   ```bash
   flutter pub get  

2. Run the app:
   ```bash
   flutter run
