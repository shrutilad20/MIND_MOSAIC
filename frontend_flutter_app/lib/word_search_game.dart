import 'package:flutter/material.dart';
import 'dart:math';

class WordSearchGame extends StatefulWidget {
  const WordSearchGame({super.key});

  @override
  State<WordSearchGame> createState() => _WordSearchGameState();
}

class _WordSearchGameState extends State<WordSearchGame> with SingleTickerProviderStateMixin {
  late AnimationController _celebrationController;
  
  final List<String> words = ['LOVE', 'CARE', 'HOPE', 'CALM', 'HOME'];
  final List<String> foundWords = [];
  List<List<String>> grid = [];
  final int gridSize = 8;
  
  List<Point<int>> selectedCells = [];
  String currentWord = '';

  @override
  void initState() {
    super.initState();
    _generateGrid();
    _celebrationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _celebrationController.dispose();
    super.dispose();
  }

  void _generateGrid() {
    grid = List.generate(
      gridSize,
      (_) => List.generate(gridSize, (_) => ''),
    );

    final random = Random();
    
    // Place words
    for (String word in words) {
      bool placed = false;
      int attempts = 0;
      
      while (!placed && attempts < 100) {
        int row = random.nextInt(gridSize);
        int col = random.nextInt(gridSize);
        bool horizontal = random.nextBool();
        
        if (horizontal && col + word.length <= gridSize) {
          bool canPlace = true;
          for (int i = 0; i < word.length; i++) {
            if (grid[row][col + i].isNotEmpty) {
              canPlace = false;
              break;
            }
          }
          
          if (canPlace) {
            for (int i = 0; i < word.length; i++) {
              grid[row][col + i] = word[i];
            }
            placed = true;
          }
        } else if (!horizontal && row + word.length <= gridSize) {
          bool canPlace = true;
          for (int i = 0; i < word.length; i++) {
            if (grid[row + i][col].isNotEmpty) {
              canPlace = false;
              break;
            }
          }
          
          if (canPlace) {
            for (int i = 0; i < word.length; i++) {
              grid[row + i][col] = word[i];
            }
            placed = true;
          }
        }
        attempts++;
      }
    }

    // Fill empty cells
    const letters = 'ABCDEFGHILMNOPRSTUVWY';
    for (int i = 0; i < gridSize; i++) {
      for (int j = 0; j < gridSize; j++) {
        if (grid[i][j].isEmpty) {
          grid[i][j] = letters[random.nextInt(letters.length)];
        }
      }
    }
  }

  void _onCellTap(int row, int col) {
    setState(() {
      Point<int> cell = Point(row, col);
      
      if (selectedCells.contains(cell)) {
        _checkWord();
      } else {
        selectedCells.add(cell);
        currentWord += grid[row][col];
      }
    });
  }

  void _checkWord() {
    if (words.contains(currentWord) && !foundWords.contains(currentWord)) {
      setState(() {
        foundWords.add(currentWord);
      });
      _celebrationController.forward().then((_) {
        _celebrationController.reverse();
      });
      
      if (foundWords.length == words.length) {
        _showCompletionDialog();
      }
    }
    
    setState(() {
      selectedCells.clear();
      currentWord = '';
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFF5F7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.celebration, color: Color(0xFFE879F9), size: 32),
            SizedBox(width: 10),
            Text(
              'Wonderful!',
              style: TextStyle(
                color: Color(0xFFB794F6),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: const Text(
          'You found all the words! Great job! 🌟',
          style: TextStyle(fontSize: 16, color: Color(0xFF7C5C9E)),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                foundWords.clear();
                _generateGrid();
              });
            },
            child: const Text(
              'Play Again',
              style: TextStyle(
                color: Color(0xFFB794F6),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB794F6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(
              'Done',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFFF5F7),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF7C5C9E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Word Search',
          style: TextStyle(
            color: Color(0xFF7C5C9E),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Instructions
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE8F4FD), Color(0xFFF0E6FF)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.lightbulb_outline,
                        color: Color(0xFFE879F9),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Tap letters to form words!\nTap again to check.',
                        style: TextStyle(
                          color: Color(0xFF7C5C9E),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Words to find
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Find these words:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7C5C9E),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: words.map((word) {
                        bool found = foundWords.contains(word);
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            gradient: found
                                ? const LinearGradient(
                                    colors: [Color(0xFFB794F6), Color(0xFFE879F9)],
                                  )
                                : null,
                            color: found ? null : const Color(0xFFF0E6FF),
                            borderRadius: BorderRadius.circular(20),
                            border: found
                                ? null
                                : Border.all(
                                    color: const Color(0xFFB794F6).withOpacity(0.3),
                                    width: 1.5,
                                  ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (found)
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              if (found) const SizedBox(width: 6),
                              Text(
                                word,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: found ? Colors.white : const Color(0xFF7C5C9E),
                                  decoration: found
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Grid
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFB794F6).withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: gridSize,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                        ),
                        itemCount: gridSize * gridSize,
                        itemBuilder: (context, index) {
                          int row = index ~/ gridSize;
                          int col = index % gridSize;
                          Point<int> cell = Point(row, col);
                          bool isSelected = selectedCells.contains(cell);

                          return GestureDetector(
                            onTap: () => _onCellTap(row, col),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? const LinearGradient(
                                        colors: [
                                          Color(0xFFE879F9),
                                          Color(0xFFB794F6),
                                        ],
                                      )
                                    : null,
                                color: isSelected ? null : const Color(0xFFF0E6FF),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFFE879F9)
                                              .withOpacity(0.5),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  grid[row][col],
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF7C5C9E),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Current word display
              if (currentWord.isNotEmpty)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFE5F1), Color(0xFFF0E6FF)],
                    ),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB794F6).withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    currentWord,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7C5C9E),
                      letterSpacing: 2,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}