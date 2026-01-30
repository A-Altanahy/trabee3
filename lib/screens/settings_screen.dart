import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'package:window_manager/window_manager.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _numberOfTeams = 2;
  int _gridSize = 6;
  bool _isFullScreen = false;
  late List<TextEditingController> _teamNameControllers;

  static const List<int> gridSizes = [6, 10, 15];

  static const List<Color> teamColors = [
    Color(0xFFDC143C), // Crimson
    Color(0xFF1E88E5), // Blue
    Color(0xFF43A047), // Green
    Color(0xFFFFFFFF), // White
    Color(0xFF8E24AA), // Purple
    Color(0xFFCDDC39), // Lime (was 8, now 6)
    Color(0xFFFF6D00), // Orange
    Color(0xFF795548), // Brown
  ];

  @override
  void initState() {
    super.initState();
    _checkFullScreen();
    _teamNameControllers = List.generate(
      8,
      (i) => TextEditingController(text: 'فريق ${i + 1}'),
    );
  }

  Future<void> _checkFullScreen() async {
    final isFullScreen = await windowManager.isFullScreen();
    if (mounted) {
      setState(() => _isFullScreen = isFullScreen);
    }
  }

  Future<void> _toggleFullScreen() async {
    final isFullScreen = await windowManager.isFullScreen();
    if (isFullScreen) {
      await windowManager.setFullScreen(false);
    } else {
      await windowManager.setFullScreen(true);
    }
    _checkFullScreen();
  }

  @override
  void dispose() {
    for (var controller in _teamNameControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF0f0f1a)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                // Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(
                        _isFullScreen
                            ? Icons.fullscreen_exit
                            : Icons.fullscreen,
                        color: Colors.white54,
                      ),
                      onPressed: _toggleFullScreen,
                    ),
                    const Text(
                      'ترابيع',
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the row
                  ],
                ),

                const Spacer(flex: 1),

                // Grid Size
                _buildLabel('حجم الشبكة'),
                const SizedBox(height: 10),
                Row(
                  children: gridSizes.map((size) {
                    final isSelected = _gridSize == size;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _gridSize = size),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF667eea)
                                : Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              '${size}×$size',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white54,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const Spacer(flex: 1),

                // Number of Teams
                _buildLabel('عدد الفرق'),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(7, (index) {
                    final count = index + 2;
                    final isSelected = _numberOfTeams == count;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _numberOfTeams = count),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? teamColors[index]
                                : Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              '$count',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white54,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                const Spacer(flex: 1),

                // Team Names
                _buildLabel('أسماء الفرق'),
                const SizedBox(height: 10),
                Expanded(
                  flex: 4,
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: _numberOfTeams,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: teamColors[index],
                                borderRadius: BorderRadius.circular(7),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: SizedBox(
                                height: 42,
                                child: TextField(
                                  controller: _teamNameControllers[index],
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white.withOpacity(0.05),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const Spacer(flex: 1),

                // Start Button
                GestureDetector(
                  onTap: _startGame,
                  child: Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Text(
                        'ابدأ اللعبة',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: Colors.white.withOpacity(0.5),
          fontWeight: FontWeight.w500,
        ),
        textDirection: TextDirection.rtl,
      ),
    );
  }

  void _startGame() {
    final teamNames = _teamNameControllers
        .sublist(0, _numberOfTeams)
        .map((c) => c.text.isEmpty ? 'فريق' : c.text)
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GameScreen(
          numberOfTeams: _numberOfTeams,
          gridSize: _gridSize,
          teamColors: teamColors.sublist(0, _numberOfTeams),
          teamNames: teamNames,
        ),
      ),
    );
  }
}
