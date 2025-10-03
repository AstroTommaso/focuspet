import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/pixel_button.dart';
import '../widgets/cloud_widget.dart';
import '../widgets/background_decorations.dart';
import '../models/game_state.dart';
import '../models/style_settings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<GameState, StyleSettings>(
      builder: (context, gameState, styleSettings, child) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: styleSettings.backgroundColor,
          ),
          child: Stack(
            children: [
              // Nuvole animate di sfondo
              const AnimatedBackgroundClouds(),
              // Elementi fluttuanti (opzionale)
              const FloatingElements(),
              // Contenuto principale
              Column(
            children: [
              const SizedBox(height: 12),
              // Banner "INIZIAMO!"
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6AD1F3),
                    border: Border.all(color: const Color(0xFF2D1836), width: 4),
                    boxShadow: const [
                      BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                    ],
                  ),
                  child: const Text(
                    "IL TUO PET TI ASPETTA!",
                    style: TextStyle(
                      fontFamily: "PressStart2P",
                      fontSize: 14,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              // Nuvoletta
              Container(
                margin: const EdgeInsets.only(top: 6, bottom: 2),
                child: const CloudWidget(),
              ),
              // Pet + livello
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    gameState.petImage,
                    width: 120,
                    height: 120,
                  ),
                  Positioned(
                    right: 90,
                    top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE77AB5),
                        border: Border.all(color: const Color(0xFF2D1836), width: 3),
                        boxShadow: const [
                          BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                        ],
                      ),
                      child: Text(
                        "Lv${gameState.level}",
                        style: const TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          // Linea decorativa
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 4,
            width: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFB2A3C2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
              // Timer con selezione durata
              Column(
                children: [
                  // Selezione durata timer
                  if (!gameState.isRunning)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildTimerButton("5m", 300, gameState, styleSettings),
                          const SizedBox(width: 6),
                          _buildTimerButton("15m", 900, gameState, styleSettings),
                          const SizedBox(width: 6),
                          _buildTimerButton("25m", 1500, gameState, styleSettings),
                          const SizedBox(width: 6),
                          _buildTimerButton("45m", 2700, gameState, styleSettings),
                        ],
                      ),
                    ),
                  // Timer display
                  Center(
                    child: Container(
                      width: 220,
                      height: 80,
                      decoration: BoxDecoration(
                        color: styleSettings.timerColor,
                        border: Border.all(color: const Color(0xFF2D1836), width: 5),
                        boxShadow: const [
                          BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                        ],
                      ),
                      child: Center(
                        child: Text(
                          gameState.formattedTime,
                          style: const TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 32,
                            color: Colors.white,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Bottoni controllo timer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PixelButton(
                    text: gameState.isRunning ? "STOP" : "START",
                    color: gameState.isRunning ? const Color(0xFFE77AB5) : const Color(0xFF7EDB8A),
                    onPressed: gameState.startStopTimer,
                    width: 120,
                  ),
                  const SizedBox(width: 16),
                  PixelButton(
                    text: "RESET",
                    color: const Color(0xFFB2A3C2),
                    onPressed: gameState.resetTimer,
                    width: 100,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // Progress bar livello più evidente
              Container(
                width: double.infinity,
                height: 70,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: styleSettings.timerColor,
                  border: Border.all(color: const Color(0xFF2D1836), width: 4),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(color: Colors.black38, offset: Offset(4, 4), blurRadius: 3)
                  ],
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      left: 16,
                      top: 10,
                      child: Text(
                        "NEXT LV",
                        style: TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 12,
                          color: Color(0xFF2D1836),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 16,
                      top: 10,
                      child: Text(
                        "${(gameState.xp / 60).floor()}/${(gameState.xpToNext / 60).floor()}m",
                        style: const TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 12,
                          color: Color(0xFF2D1836),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      right: 16,
                      child: Container(
                        height: 18,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8E8E8),
                          border: Border.all(color: const Color(0xFF2D1836), width: 3),
                        ),
                        child: Stack(
                          children: [
                            FractionallySizedBox(
                              widthFactor: gameState.xpProgress,
                              alignment: Alignment.centerLeft,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB2E3C2),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                            // Texture diagonale
                            Positioned.fill(
                              child: CustomPaint(
                                painter: _DiagonalStripesPainter(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
                const Spacer(),
              ],
              ),
              // Prato in basso
              const GrassPatch(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimerButton(String label, int seconds, GameState gameState, StyleSettings styleSettings) {
    final bool isSelected = gameState.targetSeconds == seconds;
    
    return GestureDetector(
      onTap: () => gameState.setTimerTarget(seconds),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? styleSettings.timerColor : Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: const Color(0xFF2D1836), 
            width: isSelected ? 3 : 2,
          ),
          boxShadow: isSelected ? [
            const BoxShadow(color: Colors.black38, offset: Offset(2, 2))
          ] : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: "PressStart2P",
            fontSize: 10,
            color: isSelected ? Colors.white : const Color(0xFF2D1836),
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}

// Texture diagonale progress bar
class _DiagonalStripesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black12
      ..strokeWidth = 2;
    for (double x = 0; x < size.width; x += 8) {
      canvas.drawLine(Offset(x, 0), Offset(x - 8, size.height), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
