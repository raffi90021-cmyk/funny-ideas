import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const StarAtlasApp());
}

// Star information model
class StarInfo {
  final String name;
  final String description;
  final double x;
  final double y;
  final double size;

  const StarInfo({
    required this.name,
    required this.description,
    required this.x,
    required this.y,
    required this.size,
  });
}

// Stars data
const List<StarInfo> stars = [
  StarInfo(
    name: 'Sirius',
    description: 'The brightest star in the night sky.',
    x: 0.20,
    y: 0.22,
    size: 32,
  ),
  StarInfo(
    name: 'Polaris',
    description: 'Known as the North Star.',
    x: 0.48,
    y: 0.35,
    size: 28,
  ),
  StarInfo(
    name: 'Arcturus',
    description: 'One of the brightest stars visible from Earth.',
    x: 0.12,
    y: 0.48,
    size: 23,
  ),
  StarInfo(
    name: 'Betelgeuse',
    description: 'A famous red supergiant star.',
    x: 0.82,
    y: 0.43,
    size: 30,
  ),
  StarInfo(
    name: 'Rigel',
    description: 'A brilliant blue supergiant in Orion.',
    x: 0.35,
    y: 0.57,
    size: 22,
  ),
  StarInfo(
    name: 'Altair',
    description: 'A bright star in the Aquila constellation.',
    x: 0.65,
    y: 0.62,
    size: 26,
  ),
  StarInfo(
    name: 'Deneb',
    description: 'A luminous star in the Cygnus constellation.',
    x: 0.90,
    y: 0.70,
    size: 21,
  ),
  StarInfo(
    name: 'Spica',
    description: 'The brightest star in Virgo.',
    x: 0.18,
    y: 0.78,
    size: 24,
  ),
  StarInfo(
    name: 'Capella',
    description: 'A bright star system in Auriga.',
    x: 0.50,
    y: 0.85,
    size: 29,
  ),
];

class StarAtlasApp extends StatelessWidget {
  const StarAtlasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Star Atlas',
      theme: ThemeData.dark(),
      home: const StarAtlasScreen(),
    );
  }
}

class StarAtlasScreen extends StatefulWidget {
  const StarAtlasScreen({super.key});

  @override
  State<StarAtlasScreen> createState() => _StarAtlasScreenState();
}

class _StarAtlasScreenState extends State<StarAtlasScreen>
    with SingleTickerProviderStateMixin {
  StarInfo? selectedStar;

  late final AnimationController twinkleController;
  late final Animation<double> twinkleAnimation;
  late final Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    twinkleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    twinkleAnimation = Tween<double>(begin: 0.35, end: 1.0).animate(
      CurvedAnimation(parent: twinkleController, curve: Curves.easeInOut),
    );

    slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
          CurvedAnimation(
            parent: twinkleController,
            curve: Curves.elasticInOut,
          ),
        );
  }

  @override
  void dispose() {
    twinkleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                // Night sky background
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF080817),
                          Color.fromARGB(255, 24, 14, 58),
                          Color.fromARGB(255, 41, 5, 72),
                        ],
                      ),
                    ),
                  ),
                ),

                // Background tiny stars
                ...List.generate(90, (index) {
                  final random = Random(index);

                  final x = random.nextDouble() * constraints.maxWidth;
                  final y = random.nextDouble() * constraints.maxHeight;
                  final size = random.nextDouble() * 2 + 0.5;

                  return Positioned(
                    left: x,
                    top: y,
                    child: Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: random.nextDouble() * 0.5 + 0.2,
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                }),

                // App title
                const Positioned(
                  top: 20,
                  left: 20,
                  child: Text(
                    'Stellara✦',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFE6B0),
                    ),
                  ),
                ),

                // Stars
                ...stars.map((star) {
                  return Positioned(
                    left: star.x * constraints.maxWidth,
                    top: star.y * constraints.maxHeight,
                    child: Transform.translate(
                      offset: Offset(-star.size / 2, -star.size / 2),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedStar = star;
                          });
                        },
                        child: FadeTransition(
                          opacity: twinkleAnimation,
                          child: Container(
                            width: star.size + 20,
                            height: star.size + 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFFD98A)
                                      .withValues(alpha: 0.35),
                                  blurRadius: 18,
                                  spreadRadius: 3,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.auto_awesome,
                              size: star.size,
                              color: const Color(0xFFFFD98A),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                // Selected star information
                if (selectedStar != null)
                  Positioned(
                    left:
                        (selectedStar!.x * constraints.maxWidth >
                                    constraints.maxWidth / 2
                                ? selectedStar!.x * constraints.maxWidth - 240
                                : selectedStar!.x * constraints.maxWidth +
                                      selectedStar!.size +
                                      20)
                            .clamp(8.0, max(8.0, constraints.maxWidth - 228))
                            .toDouble(),

                    top: (selectedStar!.y * constraints.maxHeight - 40)
                        .clamp(8.0, max(8.0, constraints.maxHeight - 160))
                        .toDouble(),

                    child: SlideTransition(
                      position: slideAnimation,
                      child: Container(
                        width: 220,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF25132F),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: const Color(0xFFD9A85B),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    selectedStar!.name,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFE6B0),
                                    ),
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      selectedStar = null;
                                    });
                                  },
                                  icon: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            Text(
                              selectedStar!.description,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // Instruction
                if (selectedStar == null)
                  const Positioned(
                    bottom: 25,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        'Tap on any star to explore',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
