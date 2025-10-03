import 'package:flutter/material.dart';

class PixelNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const PixelNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: Color(0xFF2D1836),
        border: Border(
          top: BorderSide(color: Color(0xFF2D1836), width: 7),
        ),
      ),
      child: Row(
        children: [
          _pixelNavButton("HOME", "assets/images/icon_home.png", 0),
          _pixelNavButton("EVOLUZ.", "assets/images/icon_evol.png", 1),
          _pixelNavButton("STATS", "assets/images/icon_stats.png", 2),
          _pixelNavButton("PETS", "assets/images/icon_pets.png", 3),
          _pixelNavButton("STYLE", "assets/images/icon_style.png", 4),
        ],
      ),
    );
  }

  Widget _pixelNavButton(String label, String iconPath, int index) {
    final bool selected = currentIndex == index;
    
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          height: 80,
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF6AD1F3) : const Color(0xFFE8DFF5),
            border: Border.all(color: const Color(0xFF2D1836), width: 3),
            boxShadow: selected ? const [
              BoxShadow(color: Colors.black38, offset: Offset(2, 2))
            ] : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icona placeholder o immagine
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: selected ? Colors.white : const Color(0xFF2D1836),
                  border: Border.all(color: const Color(0xFF2D1836), width: 2),
                ),
                child: Center(
                  child: _getIconWidget(index, selected),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontFamily: "PressStart2P",
                  fontSize: 8,
                  color: selected ? Colors.white : const Color(0xFF2D1836),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getIconWidget(int index, bool selected) {
    final iconColor = selected ? const Color(0xFF2D1836) : Colors.white;
    
    switch (index) {
      case 0: // HOME
        return Icon(Icons.home, size: 16, color: iconColor);
      case 1: // EVOLUZ
        return Icon(Icons.pets, size: 16, color: iconColor);
      case 2: // STATS
        return Icon(Icons.bar_chart, size: 16, color: iconColor);
      case 3: // PETS
        return Icon(Icons.favorite, size: 16, color: iconColor);
      case 4: // STYLE
        return Icon(Icons.palette, size: 16, color: iconColor);
      default:
        return Icon(Icons.home, size: 16, color: iconColor);
    }
  }
}
