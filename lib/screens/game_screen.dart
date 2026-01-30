import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GameScreen extends StatefulWidget {
  final int numberOfTeams;
  final int gridSize;
  final List<Color> teamColors;
  final List<String> teamNames;

  const GameScreen({
    super.key,
    required this.numberOfTeams,
    required this.gridSize,
    required this.teamColors,
    required this.teamNames,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<List<int?>> grid;
  List<List<List<int?>>> _history = [];
  int selectedTeam = 0;

  static const List<String> arabicLetters = [
    'أ',
    'ب',
    'ج',
    'د',
    'هـ',
    'و',
    'ز',
    'ح',
    'ط',
    'ي',
    'ك',
    'ل',
    'م',
    'ن',
    'س',
    'ع',
    'ف',
    'ص',
    'ق',
    'ر',
    'ش',
    'ت',
    'ث',
    'خ',
    'ذ',
    'ض',
    'ظ',
    'غ',
  ];

  @override
  void initState() {
    super.initState();
    _initializeGrid();
  }

  void _initializeGrid() {
    grid = List.generate(
      widget.gridSize,
      (_) => List.generate(widget.gridSize, (_) => null),
    );
    _history.clear();
  }

  void _saveState() {
    final newState = grid
        .map((row) => row.map((cell) => cell).toList())
        .toList();
    _history.add(newState);
  }

  void _undo() {
    if (_history.isEmpty) return;
    setState(() {
      grid = _history.removeLast();
    });
  }

  Map<int, int> get teamScores {
    Map<int, int> scores = {};
    for (int i = 0; i < widget.numberOfTeams; i++) {
      scores[i] = 0;
    }
    for (int row = 0; row < widget.gridSize; row++) {
      for (int col = 0; col < widget.gridSize; col++) {
        if (grid[row][col] != null) {
          scores[grid[row][col]!] = (scores[grid[row][col]!] ?? 0) + 1;
        }
      }
    }
    return scores;
  }

  void _onCellTap(int row, int col) {
    if (grid[row][col] != null) return;

    _saveState();

    setState(() {
      grid[row][col] = selectedTeam;
      _colorCell(row - 1, col);
      _colorCell(row + 1, col);
      _colorCell(row, col - 1);
      _colorCell(row, col + 1);
    });
  }

  void _colorCell(int row, int col) {
    if (row >= 0 &&
        row < widget.gridSize &&
        col >= 0 &&
        col < widget.gridSize) {
      grid[row][col] = selectedTeam;
    }
  }

  void _resetGame() {
    setState(() => _initializeGrid());
  }

  @override
  Widget build(BuildContext context) {
    final scores = teamScores;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () {
          Navigator.of(context).pop();
        },
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF1a1a2e), Color(0xFF0f0f1a)],
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  // Left Side Panel
                  Container(
                    width: 200,
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: Colors.white.withOpacity(0.05),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Header - back button
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.arrow_back_ios_new,
                                    color: Colors.white54,
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'العودة',
                                    style: TextStyle(
                                      color: Colors.white54,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Team selector
                        Expanded(child: _buildTeamSelector(scores)),

                        // Action Buttons
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              // Undo button
                              GestureDetector(
                                onTap: _history.isEmpty ? null : _undo,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _history.isEmpty
                                        ? Colors.white.withOpacity(0.02)
                                        : Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: _history.isEmpty
                                          ? Colors.white.withOpacity(0.02)
                                          : Colors.white10,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'تراجع',
                                      style: TextStyle(
                                        color: _history.isEmpty
                                            ? Colors.white24
                                            : Colors.white54,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Reset button
                              GestureDetector(
                                onTap: _resetGame,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.white10),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'إعادة',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Right Side - Grid
                  Expanded(child: Center(child: _buildGridWithLabels())),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTeamSelector(Map<int, int> scores) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(widget.numberOfTeams, (index) {
            final isSelected = selectedTeam == index;
            final score = scores[index] ?? 0;
            return GestureDetector(
              onTap: () => setState(() => selectedTeam = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: widget.teamColors[index].withOpacity(
                    isSelected ? 1.0 : 0.2,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: isSelected
                      ? Border.all(color: Colors.white, width: 2)
                      : Border.all(
                          color: widget.teamColors[index].withOpacity(0.5),
                        ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: widget.teamColors[index].withOpacity(0.4),
                            blurRadius: 10,
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.teamNames[index],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isSelected ? 15 : 14,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$score',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildGridWithLabels() {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final padding = MediaQuery.of(context).padding;

    // Available space for the grid
    // Side panel is 200 width
    final availableWidth = screenWidth - 200 - padding.horizontal - 32;
    final availableHeight = screenHeight - padding.vertical - 60;

    final size = availableWidth < availableHeight
        ? availableWidth
        : availableHeight;
    final cellSize = size / widget.gridSize;
    const labelSize = 26.0;

    return Padding(
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Column headers
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: labelSize),
              ...List.generate(widget.gridSize, (col) {
                return SizedBox(
                  width: cellSize,
                  height: labelSize,
                  child: Center(
                    child: Text(
                      arabicLetters[col],
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
          // Grid rows
          ...List.generate(widget.gridSize, (row) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: labelSize,
                  height: cellSize,
                  child: Center(
                    child: Text(
                      '${row + 1}',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                ...List.generate(widget.gridSize, (col) {
                  return _buildCell(row, col, cellSize);
                }),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCell(int row, int col, double size) {
    final teamIndex = grid[row][col];
    final isEmpty = teamIndex == null;
    final color = isEmpty
        ? const Color(
            0xFF282840,
          ) // Slightly lighter than background to show facets
        : widget.teamColors[teamIndex];

    Widget? label;
    if (isEmpty) {
      label = Center(
        child: Text(
          '${row + 1}${arabicLetters[col]}',
          style: TextStyle(
            color: Colors.white.withOpacity(0.3),
            fontWeight: FontWeight.bold,
            fontSize: size * 0.4,
            shadows: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 2,
                offset: const Offset(1, 1),
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => _onCellTap(row, col),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: size - 3,
        height: size - 3,
        margin: const EdgeInsets.all(1.5),
        child: _buildGemCell(color, size, child: label),
      ),
    );
  }

  Widget _buildGemCell(Color color, double size, {Widget? child}) {
    return Stack(
      children: [
        // 1. Shadow (Base Container)
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                offset: const Offset(2, 3),
                blurRadius: 5,
              ),
            ],
          ),
        ),

        // 2. Faceted Gem (Custom Painter)
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CustomPaint(
            size: Size(size, size),
            painter: GemPainter(color: color),
          ),
        ),

        // 3. Optional Child (Label)
        // Placing it here puts it ON TOP of the facets but UNDER the gloss
        if (child != null) Positioned.fill(child: child),
      ],
    );
  }
}

class GemPainter extends CustomPainter {
  final Color color;

  GemPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // slight blur to soften the edges (The "Not that sharp" request)
    final Paint paint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);

    final Path path = Path();
    final double halfWidth = size.width / 2;
    final double halfHeight = size.height / 2;
    final Offset center = Offset(halfWidth, halfHeight);

    // Top Facet (Lighter)
    paint.color = Color.lerp(color, Colors.white, 0.3)!; // Reduced contrast
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(center.dx, center.dy);
    path.close();
    canvas.drawPath(path, paint);

    // Right Facet (Darker)
    path.reset();
    paint.color = Color.lerp(color, Colors.black, 0.1)!; // Less black
    path.moveTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(center.dx, center.dy);
    path.close();
    canvas.drawPath(path, paint);

    // Bottom Facet (Darkest)
    path.reset();
    paint.color = Color.lerp(color, Colors.black, 0.2)!; // Less black
    path.moveTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.lineTo(center.dx, center.dy);
    path.close();
    canvas.drawPath(path, paint);

    // Left Facet (Lightest/Medium)
    path.reset();
    paint.color = Color.lerp(color, Colors.white, 0.05)!; // Reduced contrast
    path.moveTo(0, size.height);
    path.lineTo(0, 0);
    path.lineTo(center.dx, center.dy);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
