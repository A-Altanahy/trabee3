# Trabee3 (ترابيع)

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Game](https://img.shields.io/badge/Type-Grid%20Strategy-success)](#features)

A Flutter grid strategy game where teams compete to claim cells and control the board. The app is designed for quick local multiplayer sessions with configurable teams, colors, and board sizes.

## Features

- Team-based cell claiming gameplay.
- Configurable team names, colors, and team count.
- Multiple grid sizes for short or longer matches.
- Arabic interface and Arabic numerals.
- Fullscreen desktop experience.
- Responsive UI for different screen sizes.
- Lightweight Flutter codebase with a clear screen-based structure.

## Tech Stack

- Flutter and Dart.
- `google_fonts` for typography.
- `window_manager` for desktop fullscreen and window behavior.

## Architecture

```text
lib/
├── main.dart                         # App bootstrap and desktop window setup
└── screens/
    ├── settings_screen.dart          # Team and board configuration
    └── game_screen.dart              # Main grid gameplay
```

## Running Locally

```bash
git clone https://github.com/A-Altanahy/trabee3.git
cd trabee3
flutter pub get
flutter run -d windows
```

For another available target:

```bash
flutter run -d chrome
flutter run -d macos
flutter run -d linux
```

## Testing

```bash
flutter test
```

## Portfolio Focus

This project demonstrates a compact Flutter game loop, configurable UI state, responsive layout decisions, and desktop-friendly interaction design.
