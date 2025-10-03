import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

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
              // Titolo "STATISTICHE"
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE77AB5),
                  border: Border.all(color: const Color(0xFF2D1836), width: 4),
                  boxShadow: const [
                    BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                  ],
                ),
                child: const Text(
                  "STATISTICHE",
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
                "I tuoi progressi",
                style: TextStyle(
                  fontFamily: "PressStart2P",
                  fontSize: 10,
                  color: Color(0xFF2D1836),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              
              // Cards statistiche principali
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _buildStatBox("Lv1", "LIVELLO", const Color(0xFF6AD1F3), gameState.level.toString()),
                    const SizedBox(width: 8),
                    _buildStatBox("0h", "TOTALE", const Color(0xFF7EDB8A), _formatTotalTime(gameState.seconds)),
                    const SizedBox(width: 8),
                    _buildStatBox("1", "GIORNI", const Color(0xFFE77AB5), gameState.currentStreak.toString()),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Tempo totale di studio
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFF2D1836), width: 4),
                  boxShadow: const [
                    BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "TEMPO TOTALE DI STUDIO",
                      style: TextStyle(
                        fontFamily: "PressStart2P",
                        fontSize: 12,
                        color: Color(0xFF2D1836),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Timer display grande
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2D1836),
                        border: Border.all(color: const Color(0xFF2D1836), width: 3),
                      ),
                      child: Text(
                        gameState.formattedTime,
                        style: const TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 24,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Badge "OTTIMO LAVORO!"
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF7EDB8A),
                        border: Border.all(color: const Color(0xFF2D1836), width: 2),
                      ),
                      child: const Text(
                        "✓ OTTIMO LAVORO! ✓",
                        style: TextStyle(
                          fontFamily: "PressStart2P",
                          fontSize: 10,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Titolo "ULTIMI 7 GIORNI"
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFF2D1836),
                ),
                child: const Text(
                  "ULTIMI 7 GIORNI",
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 14,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // Grafico settimanale
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: _buildWeeklyRows(gameState),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatBox(String value, String label, Color color, String realValue) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: const Color(0xFF2D1836), width: 3),
          boxShadow: const [
            BoxShadow(color: Colors.black38, offset: Offset(2, 2))
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF2D1836), width: 2),
              ),
              child: Center(
                child: Text(
                  label == "LIVELLO" ? "Lv${realValue}" : (label == "TOTALE" ? realValue : realValue),
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: label == "LIVELLO" ? 8 : 10,
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontFamily: "PressStart2P",
                fontSize: 8,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }


  List<Widget> _buildWeeklyRows(GameState gameState) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final List<Widget> rows = [];
    
    // Costruisci gli ultimi 7 giorni
    for (int i = 6; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dayName = _getDayName(date.weekday);
      final isToday = i == 0;
      final studyTime = isToday ? "${(gameState.seconds / 60).floor()}m" : "0m";
      final progress = isToday && gameState.seconds > 0 ? 100 : 0;
      
      rows.add(_buildWeeklyRow(dayName, studyTime, progress, isToday));
    }
    
    return rows;
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case 1: return "Lun";
      case 2: return "Mar";
      case 3: return "Mer";
      case 4: return "Gio";
      case 5: return "Ven";
      case 6: return "Sab";
      case 7: return "Dom";
      default: return "Lun";
    }
  }

  Widget _buildWeeklyRow(String day, String time, int progress, [bool isToday = false]) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          // Giorno
          SizedBox(
            width: 40,
            child: Text(
              day,
              style: TextStyle(
                fontFamily: "PressStart2P",
                fontSize: 10,
                color: isToday ? const Color(0xFFE77AB5) : const Color(0xFF2D1836),
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Barra progresso
          Expanded(
            child: Container(
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: isToday ? const Color(0xFFE77AB5) : const Color(0xFF2D1836), 
                  width: isToday ? 3 : 2,
                ),
              ),
              child: Stack(
                children: [
                  if (progress > 0)
                    FractionallySizedBox(
                      widthFactor: progress / 100,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isToday ? const Color(0xFF7EDB8A) : const Color(0xFFB2E3C2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Tempo
          Container(
            width: 40,
            child: Text(
              time,
              style: TextStyle(
                fontFamily: "PressStart2P",
                fontSize: 8,
                color: isToday ? const Color(0xFFE77AB5) : const Color(0xFF2D1836),
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTotalTime(int seconds) {
    if (seconds < 60) return "${seconds}s";
    int minutes = seconds ~/ 60;
    if (minutes < 60) return "${minutes}m";
    int hours = minutes ~/ 60;
    int remainingMinutes = minutes % 60;
    return "${hours}h ${remainingMinutes}m";
  }
}
