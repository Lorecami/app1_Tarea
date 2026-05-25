import 'dart:math';
import 'package:flutter/material.dart';
import 'app.dart'; 
import 'calculadora.dart';

class BotonesPage extends StatefulWidget {
  const BotonesPage({super.key});

  @override
  State<BotonesPage> createState() => _BotonesPageState();
}

class _BotonesPageState extends State<BotonesPage>
    with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _waveController;

  // 🌸 Pantallas
  final List<Widget> _screens = [
    const Center(
      child: Text(
        "🏠 Inicio",
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Color(0xFF7D5260),
        ),
      ),
    ),

    const Center(
      child: Text(
        "💖 Favoritos",
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Color(0xFF7D5260),
        ),
      ),
    ),

    const Center(
      child: Text(
        "🔍 Buscar",
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Color(0xFF7D5260),
        ),
      ),
    ),

    const Center(
      child: Text(
        "🧮 Calculadora",
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Color(0xFF7D5260),
        ),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  void _onButtonPressed(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  // 🌸 Botones pastel animados
  Widget buildNavItem(
    IconData icon,
    int index,
  ) {
    bool isSelected = _currentIndex == index;

    List<Color> activeColors = [
      const Color(0xFFFF8FAB), // rosado
      const Color(0xFFCDB4DB), // lila
      const Color(0xFFA2D2FF), // azul pastel
      const Color(0xFFBDE0FE), // celeste
    ];

    return GestureDetector(
      onTap: () => _onButtonPressed(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(isSelected ? 16 : 12),

        decoration: BoxDecoration(
          color: isSelected
              ? activeColors[index]
              : Colors.white.withOpacity(0.35),

          borderRadius: BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: activeColors[index].withOpacity(0.35),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Icon(
          icon,
          size: isSelected ? 34 : 28,

          color: isSelected
              ? Colors.white
              : const Color(0xFF7D5260),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F2),

      // 🌸 Botón para volver al app.dart
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFC8DD),
        elevation: 8,

        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const MyApp(),
            ),
          );
        },

        child: const Icon(
          Icons.home_rounded,
          color: Colors.white,
        ),
      ),

      body: Stack(
        children: [
          // 🌸 Cambio animado de pantallas
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: _screens[_currentIndex],
          ),

          // 🌊 Barra inferior
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 120,

              child: Stack(
                children: [
                  AnimatedBuilder(
                    animation: _waveController,

                    builder: (context, _) {
                      return CustomPaint(
                        size: Size(
                          MediaQuery.of(context).size.width,
                          120,
                        ),

                        painter: WavePainter(
                          _waveController.value,
                        ),
                      );
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                    ),

                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceEvenly,

                      children: [
                        buildNavItem(
                          Icons.home_rounded,
                          0,
                        ),

                        buildNavItem(
                          Icons.favorite_rounded,
                          1,
                        ),

                        buildNavItem(
                          Icons.search_rounded,
                          2,
                        ),

                        GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CalculadoraPage(),
      ),
    );
  },

  child: AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      color: const Color(0xFFBDE0FE),

      borderRadius: BorderRadius.circular(22),

      boxShadow: [
        BoxShadow(
          color: const Color(0xFFBDE0FE).withOpacity(0.35),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ],
    ),

    child: const Icon(
      Icons.calculate_rounded,
      size: 34,
      color: Colors.white,
    ),
  ),
),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🌊 Ola pastel elegante
class WavePainter extends CustomPainter {
  final double value;

  WavePainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFD6E0);

    final path = Path();

    double waveHeight = 12;
    double waveLength = size.width / 1.5;
    double speed = value * 2 * pi;

    path.moveTo(0, size.height * 0.45);

    for (double i = 0; i <= size.width; i++) {
      path.lineTo(
        i,
        size.height * 0.45 +
            sin(
                  (i / waveLength * 2 * pi) + speed,
                ) *
                waveHeight,
      );
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawShadow(
      path,
      Colors.black.withOpacity(0.08),
      10,
      false,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(
    covariant CustomPainter oldDelegate,
  ) {
    return true;
  }
}