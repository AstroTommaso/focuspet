import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class EvolutionScreen extends StatelessWidget {
  const EvolutionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameState>(
      builder: (context, gameState, child) {
        return Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF9BD8F3),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Titolo "EVOLUZIONE PET"
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF7EDB8A),
                  border: Border.all(color: const Color(0xFF2D1836), width: 4),
                  boxShadow: const [
                    BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                  ],
                ),
                child: const Text(
                  "EVOLUZIONE PET",
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 16,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              // Sottotitolo
              const Text(
                "Studia per far crescere\nil tuo compagno!",
                style: TextStyle(
                  fontFamily: "PressStart2P",
                  fontSize: 10,
                  color: Color(0xFF2D1836),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              
              // Pet corrente grande
              Container(
                width: double.infinity,
                height: 200,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF9BD8F3),
                  border: Border.all(color: const Color(0xFF2D1836), width: 4),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        gameState.petImage,
                        width: 120,
                        height: 120,
                      ),
                    ),
                    // Badge livello corrente
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE77AB5),
                          border: Border.all(color: const Color(0xFF2D1836), width: 3),
                        ),
                        child: Text(
                          "LV${gameState.level} - CUCCIOLO",
                          style: const TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    // Testo "Inizio del viaggio!"
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          border: Border.all(color: const Color(0xFF2D1836), width: 2),
                        ),
                        child: const Text(
                          "Inizio del viaggio!",
                          style: TextStyle(
                            fontFamily: "PressStart2P",
                            fontSize: 8,
                            color: Color(0xFF2D1836),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Titolo "TUTTI GLI STADI"
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFF2D1836),
                ),
                child: const Text(
                  "TUTTI GLI STADI",
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 14,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // Lista stadi
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildEvolutionCard("CUCCIOLO", "Inizio del viaggio!", "Lv1", const Color(0xFF7EDB8A), true, gameState.level),
                      const SizedBox(height: 8),
                      _buildEvolutionCard("GIOVANE", "Sta per sbloccare", "Lv5", const Color(0xFF6AD1F3), false, gameState.level),
                      const SizedBox(height: 8),
                      _buildEvolutionCard("ADULTO", "Sta per sbloccare", "Lv9", const Color(0xFFE77AB5), false, gameState.level),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEvolutionCard(String name, String description, String level, Color color, bool isUnlocked, int currentLevel) {
    final bool isCurrentStage = (name == "CUCCIOLO" && currentLevel < 5) ||
                               (name == "GIOVANE" && currentLevel >= 5 && currentLevel < 9) ||
                               (name == "ADULTO" && currentLevel >= 9);
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isUnlocked ? color.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
        border: Border.all(
          color: isCurrentStage ? color : const Color(0xFF2D1836),
          width: isCurrentStage ? 4 : 2,
        ),
        boxShadow: isCurrentStage ? const [
          BoxShadow(color: Colors.black38, offset: Offset(2, 2))
        ] : null,
      ),
      child: Row(
        children: [
          // Icona stage
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isUnlocked ? color : Colors.grey,
              border: Border.all(color: const Color(0xFF2D1836), width: 2),
            ),
            child: Center(
              child: isCurrentStage 
                ? const Icon(Icons.star, color: Colors.white, size: 24)
                : Icon(
                    isUnlocked ? Icons.check : Icons.lock,
                    color: Colors.white,
                    size: 20,
                  ),
            ),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: color,
                        border: Border.all(color: const Color(0xFF2D1836), width: 2),
                      ),
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 10,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFF2D1836), width: 1),
                      ),
                      child: Text(
                        level,
                        style: const TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 8,
                          color: Color(0xFF2D1836),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 8,
                    color: isUnlocked ? const Color(0xFF2D1836) : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
