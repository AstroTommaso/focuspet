import 'package:flutter/material.dart';

/// Widget ottimizzato per visualizzare le GIF dei pets
/// Preparato per le future animazioni GIF
class PetGifWidget extends StatelessWidget {
  final String gifPath;
  final double width;
  final double height;
  final bool isUnlocked;
  final Color? overlayColor;
  final String? placeholderText;

  const PetGifWidget({
    super.key,
    required this.gifPath,
    this.width = 120,
    this.height = 120,
    this.isUnlocked = true,
    this.overlayColor,
    this.placeholderText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF2D1836), width: 2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Stack(
          children: [
            // Per ora usa placeholder, poi sarà sostituito con Image.network per GIF
            Container(
              width: double.infinity,
              height: double.infinity,
              color: overlayColor?.withOpacity(0.1) ?? Colors.grey.withOpacity(0.1),
              child: Center(
                child: Text(
                  placeholderText ?? 'GIF',
                  style: TextStyle(
                    fontFamily: "PressStart2P",
                    fontSize: width / 8,
                    color: isUnlocked 
                      ? (overlayColor ?? const Color(0xFF2D1836))
                      : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            // Overlay per pets bloccati
            if (!isUnlocked)
              Container(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: const Center(
                  child: Icon(
                    Icons.lock,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
              
            // TODO: Sostituire con questo codice quando avrai le GIF:
            /*
            Image.network(
              gifPath,
              width: width,
              height: height,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey.withOpacity(0.1),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.withOpacity(0.1),
                  child: const Center(
                    child: Icon(Icons.error, color: Colors.red),
                  ),
                );
              },
              color: isUnlocked ? null : Colors.grey,
              colorBlendMode: isUnlocked ? null : BlendMode.saturation,
            ),
            */
          ],
        ),
      ),
    );
  }
}

/// Widget helper per animazioni future
class AnimatedPetWidget extends StatefulWidget {
  final String gifPath;
  final double size;
  final bool isActive;

  const AnimatedPetWidget({
    super.key,
    required this.gifPath,
    this.size = 120,
    this.isActive = false,
  });

  @override
  State<AnimatedPetWidget> createState() => _AnimatedPetWidgetState();
}

class _AnimatedPetWidgetState extends State<AnimatedPetWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    if (widget.isActive) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(AnimatedPetWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
        _controller.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isActive ? _scaleAnimation.value : 1.0,
          child: PetGifWidget(
            gifPath: widget.gifPath,
            width: widget.size,
            height: widget.size,
          ),
        );
      },
    );
  }
}
