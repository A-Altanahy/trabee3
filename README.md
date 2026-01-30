# Trabee3 (ترابيع)

Trabee3 is an engaging Flutter-based grid strategy game where teams compete to conquer territory by clicking cells. The goal is simple: select a cell to claim it for your team and dominate the board!

## Features

- **Strategic Gameplay**: Claim cells to expand your territory.
- **Team Customization**: Create up to 8 teams with custom names and distinct colors.
- **Grid Dynamics**: Choose from different grid sizes (6x6, 10x10, 15x15) for varied difficulty.
- **Full Customization**: Rename teams, select colors, and manage team counts.
- **Arabic Language Support**: Fully localized interface with Arabic numerals and text.
- **Full Screen Mode**: Immersive gameplay experience.
- **Responsive Design**: Adapts beautifully to different screen sizes.

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version recommended)
- Dart SDK
- Git

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/A-Altanahy/trabee3.git
    cd trabee3
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the application**:
    ```bash
    flutter run
    ```
    Typically, for Windows desktop:
    ```bash
    flutter run -d windows
    ```

## Development

This project follows standard Flutter project structure. Key directories:

- `lib/main.dart`: Application entry point.
- `lib/screens/game_screen.dart`: Core game logic and UI.
- `lib/screens/settings_screen.dart`: Configuration and menu screen.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Built with Flutter.
- Uses `window_manager` for desktop window control.
