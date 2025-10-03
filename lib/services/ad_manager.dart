import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart';

class AdManager {
  static final AdManager _instance = AdManager._internal();
  factory AdManager() => _instance;
  AdManager._internal();

  // Test Ad Unit IDs (sostituire con veri ID in produzione)
  static String get bannerAdUnitId {
    if (kDebugMode) {
      // Test IDs
      if (Platform.isAndroid) {
        return 'ca-app-pub-3940256099942544/6300978111';
      } else if (Platform.isIOS) {
        return 'ca-app-pub-3940256099942544/2934735716';
      }
    }
    
    // TODO: Sostituire con i tuoi veri Ad Unit IDs
    if (Platform.isAndroid) {
      return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo Android Banner ID
    } else if (Platform.isIOS) {
      return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo iOS Banner ID
    }
    
    throw UnsupportedError('Unsupported platform');
  }

  static String get interstitialAdUnitId {
    if (kDebugMode) {
      // Test IDs
      if (Platform.isAndroid) {
        return 'ca-app-pub-3940256099942544/1033173712';
      } else if (Platform.isIOS) {
        return 'ca-app-pub-3940256099942544/4411468910';
      }
    }
    
    // TODO: Sostituire con i tuoi veri Ad Unit IDs
    if (Platform.isAndroid) {
      return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo Android Interstitial ID
    } else if (Platform.isIOS) {
      return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo iOS Interstitial ID
    }
    
    throw UnsupportedError('Unsupported platform');
  }

  // Controlli per ads intelligenti
  int _sessionCount = 0;
  int _timerStops = 0;
  DateTime? _lastInterstitialShown;
  
  // Inizializza AdMob
  static Future<void> initialize() async {
    await MobileAds.instance.initialize();
  }

  // Logica per mostrare interstitial ads
  bool shouldShowInterstitialAd() {
    // Non mostrare ads troppo frequentemente
    if (_lastInterstitialShown != null) {
      final timeSinceLastAd = DateTime.now().difference(_lastInterstitialShown!);
      if (timeSinceLastAd.inMinutes < 3) {
        return false; // Aspetta almeno 3 minuti tra ads
      }
    }

    // Mostra ad dopo ogni 3 stop del timer
    _timerStops++;
    if (_timerStops >= 3) {
      _timerStops = 0;
      _lastInterstitialShown = DateTime.now();
      return true;
    }

    return false;
  }

  // Incrementa contatore sessioni
  void incrementSessionCount() {
    _sessionCount++;
  }

  // Logica per posizionamento banner
  bool shouldShowBanner() {
    // Mostra banner dopo la prima sessione di studio
    return _sessionCount > 0;
  }

  // Reset contatori (per testing)
  void resetCounters() {
    _sessionCount = 0;
    _timerStops = 0;
    _lastInterstitialShown = null;
  }
}

// Widget Banner Ad riutilizzabile
class StudyPetBannerAd extends StatefulWidget {
  const StudyPetBannerAd({super.key});

  @override
  State<StudyPetBannerAd> createState() => _StudyPetBannerAdState();
}

class _StudyPetBannerAdState extends State<StudyPetBannerAd> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: AdManager.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              _isAdLoaded = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          print('Banner ad failed to load: $error');
          ad.dispose();
        },
        onAdOpened: (ad) {
          print('Banner ad opened');
        },
        onAdClosed: (ad) {
          print('Banner ad closed');
        },
      ),
    );

    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAdLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFFEEE9F3),
        border: Border.all(color: const Color(0xFF2D1836), width: 2),
      ),
      child: Center(
        child: SizedBox(
          width: _bannerAd!.size.width.toDouble(),
          height: _bannerAd!.size.height.toDouble(),
          child: AdWidget(ad: _bannerAd!),
        ),
      ),
    );
  }
}

// Interstitial Ad Manager
class InterstitialAdManager {
  static InterstitialAd? _interstitialAd;
  static bool _isAdLoaded = false;

  static void loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: AdManager.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isAdLoaded = true;
          
          _interstitialAd!.setImmersiveMode(true);
          
          _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdShowedFullScreenContent: (ad) {
              print('Interstitial ad showed full screen content');
            },
            onAdDismissedFullScreenContent: (ad) {
              print('Interstitial ad dismissed');
              ad.dispose();
              _isAdLoaded = false;
              // Precarica il prossimo ad
              loadInterstitialAd();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              print('Interstitial ad failed to show: $error');
              ad.dispose();
              _isAdLoaded = false;
              loadInterstitialAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          print('Interstitial ad failed to load: $error');
          _isAdLoaded = false;
        },
      ),
    );
  }

  static void showInterstitialAd() {
    if (_isAdLoaded && _interstitialAd != null) {
      _interstitialAd!.show();
    } else {
      print('Interstitial ad not ready');
      // Carica un nuovo ad per la prossima volta
      loadInterstitialAd();
    }
  }

  static void dispose() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _isAdLoaded = false;
  }
}
