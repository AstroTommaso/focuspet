import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/style_settings.dart';

class StyleScreen extends StatelessWidget {
  const StyleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StyleSettings>(
      builder: (context, styleSettings, child) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: styleSettings.backgroundColor,
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Titolo "PERSONALIZZAZIONE"
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D1836),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: const [
                    BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                  ],
                ),
                child: const Text(
                  "PERSONALIZZAZIONE",
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 12,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Sezioni di personalizzazione
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Sezione Sfondo
                      _buildSection(
                        "COLORE SFONDO",
                        _buildColorGrid(
                          StyleSettings.availableBackgrounds,
                          styleSettings.getBackgroundIndex(),
                          (index) => styleSettings.setBackgroundColor(StyleSettings.availableBackgrounds[index]),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Sezione Timer
                      _buildSection(
                        "COLORE TIMER",
                        _buildColorGrid(
                          StyleSettings.availableTimerColors,
                          styleSettings.getTimerColorIndex(),
                          (index) => styleSettings.setTimerColor(StyleSettings.availableTimerColors[index]),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Sezione Durata Timer
                      _buildSection(
                        "DURATA TIMER DEFAULT",
                        _buildTimerDurationSelector(styleSettings),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Anteprima
                      _buildPreview(styleSettings),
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

  Widget _buildSection(String title, Widget content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2D1836), width: 3),
        boxShadow: const [
          BoxShadow(color: Colors.black26, offset: Offset(3, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: "PressStart2P",
              fontSize: 10,
              color: Color(0xFF2D1836),
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }

  Widget _buildColorGrid(List<Color> colors, int selectedIndex, Function(int) onTap) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: colors.length,
      itemBuilder: (context, index) {
        final isSelected = index == selectedIndex;
        return GestureDetector(
          onTap: () => onTap(index),
          child: Container(
            decoration: BoxDecoration(
              color: colors[index],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? const Color(0xFF2D1836) : Colors.grey.shade400,
                width: isSelected ? 4 : 2,
              ),
              boxShadow: isSelected ? [
                const BoxShadow(color: Colors.black38, offset: Offset(2, 2))
              ] : null,
            ),
            child: isSelected ? 
              const Icon(
                Icons.check,
                color: Color(0xFF2D1836),
                size: 24,
              ) : null,
          ),
        );
      },
    );
  }

  Widget _buildTimerDurationSelector(StyleSettings styleSettings) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: StyleSettings.availableTimerDurations.asMap().entries.map((entry) {
        final index = entry.key;
        final duration = entry.value;
        final isSelected = index == styleSettings.getTimerDurationIndex();
        
        return GestureDetector(
          onTap: () => styleSettings.setDefaultTimerDuration(duration),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? styleSettings.timerColor : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: isSelected ? const Color(0xFF2D1836) : Colors.grey.shade400,
                width: isSelected ? 3 : 2,
              ),
            ),
            child: Text(
              styleSettings.formatDuration(duration),
              style: TextStyle(
                fontFamily: "PressStart2P",
                fontSize: 8,
                color: isSelected ? Colors.white : const Color(0xFF2D1836),
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPreview(StyleSettings styleSettings) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D1836),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: const [
          BoxShadow(color: Colors.black38, offset: Offset(3, 3))
        ],
      ),
      child: Column(
        children: [
          const Text(
            "ANTEPRIMA",
            style: TextStyle(
              fontFamily: "PressStart2P",
              fontSize: 10,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          // Mini anteprima sfondo
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: styleSettings.backgroundColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: styleSettings.timerColor,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFF2D1836), width: 2),
                ),
                child: Text(
                  styleSettings.formatDuration(styleSettings.defaultTimerDuration),
                  style: const TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: 12,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

