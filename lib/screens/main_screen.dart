import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_screen.dart';
import 'evolution_screen.dart';
import 'stats_screen.dart';
import 'pets_screen.dart';
import 'style_screen.dart';
import '../widgets/pixel_navbar.dart';
import '../models/style_settings.dart';
import '../services/ad_manager.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const HomeScreen(),
    const EvolutionScreen(),
    const StatsScreen(),
    const PetsScreen(),
    const StyleScreen(),
  ];

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StyleSettings>(
      builder: (context, styleSettings, child) {
        return Scaffold(
          backgroundColor: styleSettings.backgroundColor,
          body: Center(
            child: Container(
              width: 400,
              height: 820,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF2D1836), width: 6),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, offset: Offset(8, 8), blurRadius: 12)
                ],
              ),
              child: Column(
                children: [
                  // Header comune
                  _buildHeader(),
                  // Banner Ad discreto (solo se dovrebbe essere mostrato)
                  if (AdManager().shouldShowBanner())
                    const StudyPetBannerAd(),
                  // Schermata corrente
                  Expanded(
                    child: _screens[_currentIndex],
                  ),
                  // Navbar
                  PixelNavbar(
                    currentIndex: _currentIndex,
                    onTap: _onNavTap,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 110,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFB2A3C2), Color(0xFFB2E3C2), Color(0xFFE77AB5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
        ),
        Positioned(
          top: 20,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2D1836),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: const [
                  BoxShadow(color: Colors.black38, offset: Offset(4, 4))
                ],
              ),
              child: const Text(
                "STUDYPET",
                style: TextStyle(
                  fontFamily: "PressStart2P",
                  fontSize: 16,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 70,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _pixelSquare(const Color(0xFFE77AB5)),
              _pixelSquare(const Color(0xFF6AD1F3)),
              _pixelSquare(const Color(0xFF7EDB8A)),
              _pixelSquare(const Color(0xFFB2A3C2)),
            ],
          ),
        ),
        Positioned(
          bottom: 10,
          left: 0,
          right: 0,
          child: Container(
            height: 20,
            margin: const EdgeInsets.symmetric(horizontal: 40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF2D1836), width: 2),
            ),
            child: const Center(
              child: Text(
                "IL TUO COMPAGNO DI STUDIO",
                style: TextStyle(
                  fontFamily: "PressStart2P",
                  fontSize: 8,
                  color: Color(0xFF2D1836),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
        Positioned(
          top: 15,
          left: 15,
          child: Container(
            width: 4,
            height: 4,
            color: const Color(0xFF2D1836),
          ),
        ),
        Positioned(
          top: 15,
          right: 15,
          child: Container(
            width: 4,
            height: 4,
            color: const Color(0xFF2D1836),
          ),
        ),
        Positioned(
          bottom: 15,
          left: 15,
          child: Container(
            width: 4,
            height: 4,
            color: const Color(0xFF2D1836),
          ),
        ),
        Positioned(
          bottom: 15,
          right: 15,
          child: Container(
            width: 4,
            height: 4,
            color: const Color(0xFF2D1836),
          ),
        ),
      ],
    );
  }

  Widget _pixelSquare(Color color) {
    return Container(
      width: 4,
      height: 4,
      color: color,
    );
  }
}
