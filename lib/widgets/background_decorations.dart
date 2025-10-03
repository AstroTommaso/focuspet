import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Widget per le nuvole decorative animate
class AnimatedBackgroundClouds extends StatefulWidget {
  const AnimatedBackgroundClouds({super.key});

  @override
  State<AnimatedBackgroundClouds> createState() => _AnimatedBackgroundCloudsState();
}

class _AnimatedBackgroundCloudsState extends State<AnimatedBackgroundClouds>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late AnimationController _controller3;
  late AnimationController _controller4;
  
  late Animation<double> _animation1;
  late Animation<double> _animation2;
  late Animation<double> _animation3;
  late Animation<double> _animation4;

  @override
  void initState() {
    super.initState();
    
    // Controller per diverse velocità di movimento
    _controller1 = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();
    
    _controller2 = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    
    _controller3 = AnimationController(
      duration: const Duration(seconds: 18),
      vsync: this,
    )..repeat();
    
    _controller4 = AnimationController(
      duration: const Duration(seconds: 22),
      vsync: this,
    )..repeat();

    // Animazioni con movimento orizzontale
    _animation1 = Tween<double>(begin: -50, end: 20).animate(
      CurvedAnimation(parent: _controller1, curve: Curves.easeInOut),
    );
    
    _animation2 = Tween<double>(begin: -30, end: 30).animate(
      CurvedAnimation(parent: _controller2, curve: Curves.easeInOut),
    );
    
    _animation3 = Tween<double>(begin: -40, end: 10).animate(
      CurvedAnimation(parent: _controller3, curve: Curves.easeInOut),
    );
    
    _animation4 = Tween<double>(begin: -20, end: 25).animate(
      CurvedAnimation(parent: _controller4, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    _controller4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          // Nuvola 1 - animata
          AnimatedBuilder(
            animation: _animation1,
            builder: (context, child) {
              return Positioned(
                top: 30,
                left: 20 + _animation1.value,
                child: _buildCloud(size: 30, opacity: 0.4),
              );
            },
          ),
          // Nuvola 2 - animata
          AnimatedBuilder(
            animation: _animation2,
            builder: (context, child) {
              return Positioned(
                top: 50,
                right: 30 + _animation2.value,
                child: _buildCloud(size: 25, opacity: 0.3),
              );
            },
          ),
          // Nuvola 3 - animata
          AnimatedBuilder(
            animation: _animation3,
            builder: (context, child) {
              return Positioned(
                top: 120,
                left: 10 + _animation3.value,
                child: _buildCloud(size: 35, opacity: 0.35),
              );
            },
          ),
          // Nuvola 4 - animata
          AnimatedBuilder(
            animation: _animation4,
            builder: (context, child) {
              return Positioned(
                top: 140,
                right: 15 + _animation4.value,
                child: _buildCloud(size: 28, opacity: 0.4),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCloud({required double size, required double opacity}) {
    return CustomPaint(
      size: Size(size * 1.5, size),
      painter: CloudPainter(opacity: opacity),
    );
  }
}

/// Painter personalizzato per le nuvole
class CloudPainter extends CustomPainter {
  final double opacity;

  CloudPainter({required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    // Corpo principale della nuvola
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.2, size.height * 0.3, size.width * 0.6, size.height * 0.4),
      paint,
    );

    // Parte sinistra
    canvas.drawOval(
      Rect.fromLTWH(0, size.height * 0.4, size.width * 0.4, size.height * 0.35),
      paint,
    );

    // Parte destra
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.6, size.height * 0.35, size.width * 0.4, size.height * 0.4),
      paint,
    );

    // Parte superiore
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.3, size.height * 0.1, size.width * 0.4, size.height * 0.35),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Widget per il prato in basso
class GrassPatch extends StatelessWidget {
  const GrassPatch({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 40,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7EDB8A), Color(0xFF6BC473)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            // Texture del prato
            CustomPaint(
              size: const Size(double.infinity, 40),
              painter: GrassPainter(),
            ),
            // Piccoli fiori decorativi come immagini pixel
            Positioned(
              bottom: 8,
              left: 30,
              child: _buildPixelFlower(Colors.red),
            ),
            Positioned(
              bottom: 12,
              left: 80,
              child: _buildPixelFlower(Colors.yellow),
            ),
            Positioned(
              bottom: 6,
              right: 50,
              child: _buildPixelFlower(Colors.pink),
            ),
            Positioned(
              bottom: 10,
              right: 120,
              child: _buildPixelFlower(Colors.blue),
            ),
            Positioned(
              bottom: 14,
              left: 150,
              child: _buildPixelFlower(Colors.purple),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPixelFlower(Color color) {
    return Container(
      width: 8,
      height: 8,
      child: CustomPaint(
        painter: PixelFlowerPainter(color: color),
      ),
    );
  }
}

/// Painter per la texture del prato
class GrassPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF5CB85C).withOpacity(0.3)
      ..strokeWidth = 1;

    // Disegna fili d'erba stilizzati
    final random = math.Random(42); // Seed fisso per consistenza
    
    for (int i = 0; i < size.width; i += 4) {
      final grassHeight = 8 + random.nextDouble() * 6;
      final startY = size.height - grassHeight;
      
      canvas.drawLine(
        Offset(i.toDouble(), size.height),
        Offset(i.toDouble() + random.nextDouble() * 2 - 1, startY),
        paint,
      );
    }

    // Aggiungi alcune linee più scure per profondità
    paint.color = const Color(0xFF4A934A).withOpacity(0.2);
    for (int i = 0; i < size.width; i += 8) {
      canvas.drawLine(
        Offset(i.toDouble(), size.height),
        Offset(i.toDouble(), size.height - 4),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Painter per fiori pixel-art
class PixelFlowerPainter extends CustomPainter {
  final Color color;

  PixelFlowerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Centro del fiore
    paint.color = Colors.yellow;
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2 - 1, size.height / 2 - 1, 2, 2),
      paint,
    );
    
    // Petali
    paint.color = color;
    // Petalo sopra
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2 - 1, size.height / 2 - 3, 2, 2),
      paint,
    );
    // Petalo sotto
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2 - 1, size.height / 2 + 1, 2, 2),
      paint,
    );
    // Petalo sinistra
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2 - 3, size.height / 2 - 1, 2, 2),
      paint,
    );
    // Petalo destra
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2 + 1, size.height / 2 - 1, 2, 2),
      paint,
    );
    
    // Stelo
    paint.color = Colors.green;
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2 - 0.5, size.height / 2 + 1, 1, 3),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Widget per elementi decorativi animati (opzionale)
class FloatingElements extends StatefulWidget {
  const FloatingElements({super.key});

  @override
  State<FloatingElements> createState() => _FloatingElementsState();
}

class _FloatingElementsState extends State<FloatingElements>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late Animation<double> _animation1;
  late Animation<double> _animation2;

  @override
  void initState() {
    super.initState();
    
    _controller1 = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
    
    _controller2 = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    )..repeat();

    _animation1 = Tween<double>(
      begin: -20,
      end: 20,
    ).animate(CurvedAnimation(
      parent: _controller1,
      curve: Curves.easeInOut,
    ));

    _animation2 = Tween<double>(
      begin: -15,
      end: 15,
    ).animate(CurvedAnimation(
      parent: _controller2,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Particella fluttuante 1
        AnimatedBuilder(
          animation: _animation1,
          builder: (context, child) {
            return Positioned(
              top: 80 + _animation1.value,
              right: 40,
              child: Container(
                width: 3,
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  shape: BoxShape.circle,
                ),
              ),
            );
          },
        ),
        // Particella fluttuante 2
        AnimatedBuilder(
          animation: _animation2,
          builder: (context, child) {
            return Positioned(
              top: 150 + _animation2.value,
              left: 60,
              child: Container(
                width: 2,
                height: 2,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
