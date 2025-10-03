import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/main_screen.dart';
import 'models/game_state.dart';
import 'models/style_settings.dart';
import 'services/ad_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inizializza AdMob
  await AdManager.initialize();
  
  // Precarica il primo interstitial ad
  InterstitialAdManager.loadInterstitialAd();
  
  runApp(const StudyPetApp());
}

class StudyPetApp extends StatelessWidget {
  const StudyPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<GameState>(create: (context) => GameState()),
        ChangeNotifierProvider<StyleSettings>(create: (context) => StyleSettings()),
      ],
      child: MaterialApp(
        title: 'StudyPet',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFFEEE9F3),
          fontFamily: "PressStart2P",
        ),
        home: const MainScreen(),
      ),
    );
  }
}
