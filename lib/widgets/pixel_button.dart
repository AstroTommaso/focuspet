import 'package:flutter/material.dart';

class PixelButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;
  final double width;
  final double height;

  const PixelButton({
    super.key,
    required this.text,
    required this.color,
    required this.onPressed,
    this.width = 160,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Stack(
        children: [
          // Ombra
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              width: width,
              height: height,
              color: const Color(0xFF2D1836),
            ),
          ),
          // Bottone principale
          Container(
            width: width,
            height: height,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              border: Border.all(color: const Color(0xFF2D1836), width: 4),
              boxShadow: const [
                BoxShadow(color: Colors.black38, offset: Offset(4, 4))
              ],
            ),
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: "PressStart2P",
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
