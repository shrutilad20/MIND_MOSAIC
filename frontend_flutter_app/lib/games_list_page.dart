import 'package:flutter/material.dart';
import 'word_search_game.dart';

class GamesListPage extends StatefulWidget {
  const GamesListPage({super.key});

  @override
  State<GamesListPage> createState() => _GamesListPageState();
}

class _GamesListPageState extends State<GamesListPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  final games = [
    {
      'title': 'Word Search',
      'description': 'Find hidden words in a puzzle',
      'icon': Icons.search_rounded,
      'gradient': const LinearGradient(
        colors: [Color(0xFFB794F6), Color(0xFFE879F9)],
      ),
      'available': true,
      'route': 'word_search',
    },
    {
      'title': 'Memory Match',
      'description': 'Match pairs of cards',
      'icon': Icons.psychology_rounded,
      'gradient': const LinearGradient(
        colors: [Color(0xFFA7E9C0), Color(0xFF7FDBCA)],
      ),
      'available': false,
      'route': '',
    },
    {
      'title': 'Photo Memories',
      'description': 'Recall familiar faces',
      'icon': Icons.photo_library_rounded,
      'gradient': const LinearGradient(
        colors: [Color(0xFFFFD6B8), Color(0xFFFFB8A3)],
      ),
      'available': false,
      'route': '',
    },
    {
      'title': 'Simple Puzzle',
      'description': 'Jigsaw pieces',
      'icon': Icons.extension_rounded,
      'gradient': const LinearGradient(
        colors: [Color(0xFFFFE5B4), Color(0xFFFFD89B)],
      ),
      'available': false,
      'route': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFFF5F7),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF7C5C9E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Brain Games',
          style: TextStyle(
            color: Color(0xFF7C5C9E),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'Choose a Game',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7C5C9E),
                ),
              ),

              const SizedBox(height: 16),

              // ✅ Games Grid Section
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: games.length,
                  itemBuilder: (context, index) {
                    final game = games[index];
                    final available = game['available'] as bool;

                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.5),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: _animationController,
                          curve: Interval(index * 0.15, 0.6,
                              curve: Curves.easeOut),
                        ),
                      ),
                      child: FadeTransition(
                        opacity: _animationController,
                        child: GestureDetector(
                          onTap: () {
                            if (available && game['route'] == 'word_search') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const WordSearchGame(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      const Text('Coming soon! 🎮'),
                                  backgroundColor:
                                      const Color(0xFFB794F6),
                                ),
                              );
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 15,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),

                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(20),
                                        decoration: BoxDecoration(
                                          gradient: game['gradient'] as Gradient,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Icon(
                                          game['icon'] as IconData,
                                          size: 40,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        game['title'] as String,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF7C5C9E),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        game['description'] as String,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: const Color(0xFF7C5C9E)
                                              .withOpacity(0.7),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // ✅ Coming Soon Overlay
                                if (!available)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            Colors.white.withOpacity(0.8),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient:
                                                const LinearGradient(
                                              colors: [
                                                Color(0xFFB794F6),
                                                Color(0xFFE879F9),
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: const Text(
                                            "Coming Soon",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
