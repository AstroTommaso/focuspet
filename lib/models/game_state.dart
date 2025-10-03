import 'package:flutter/material.dart';
import 'dart:async';
import 'pet_collection.dart';
import '../services/ad_manager.dart';
import 'style_settings.dart';

class GameState extends ChangeNotifier {
  static final GameState _instance = GameState._internal();
  factory GameState() => _instance;
  GameState._internal();

  // Timer state
  Timer? _timer;
  int _seconds = 0;
  int _targetSeconds = 0; // Timer target personalizzabile
  bool _isRunning = false;
  
  // Game progress
  int _level = 1;
  int _xp = 0;
  int _xpToNext = 1800; // 30 minuti in secondi
  
  // Statistics
  int _totalSessions = 12;
  int _currentStreak = 5;
  
  // Pet system
  String _activePetId = 'pig';
  Set<String> _unlockedPets = {'pig'};
  
  // Getters
  int get seconds => _seconds;
  int get targetSeconds => _targetSeconds;
  bool get isRunning => _isRunning;
  int get level => _level;
  int get xp => _xp;
  int get xpToNext => _xpToNext;
  int get totalSessions => _totalSessions;
  int get currentStreak => _currentStreak;
  String get activePetId => _activePetId;
  Set<String> get unlockedPets => _unlockedPets;
  
  String get formattedTime {
    int minutes = _seconds ~/ 60;
    int remainingSeconds = _seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
  
  double get xpProgress => _xp / _xpToNext;
  
  String get petImage {
    // Per ora usa immagini placeholder, poi userà le GIF
    if (_level >= 10) return "assets/images/pet_adult.png";
    if (_level >= 5) return "assets/images/pet_young.png";
    return "assets/images/pet_baby.png";
  }

  Pet get activePet {
    return allPets.firstWhere(
      (pet) => pet.id == _activePetId,
      orElse: () => allPets.first,
    );
  }

  void startStopTimer() {
    if (_isRunning) {
      _timer?.cancel();
      _isRunning = false;
      
      // Logica per mostrare ads quando si ferma il timer
      if (AdManager().shouldShowInterstitialAd()) {
        InterstitialAdManager.showInterstitialAd();
      }
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        _seconds++;
        _xp++;
        
        // Level up ogni 30 minuti
        if (_xp >= _xpToNext) {
          _level++;
          _xp = 0;
          _checkAndUnlockPets(); // Controlla pets da sbloccare
        }
        notifyListeners();
      });
      _isRunning = true;
      
      // Incrementa contatore sessioni quando inizia una nuova sessione
      AdManager().incrementSessionCount();
    }
    notifyListeners();
  }

  void resetTimer() {
    _timer?.cancel();
    _seconds = 0;
    _isRunning = false;
    notifyListeners();
  }

  void setTimerTarget(int seconds) {
    _targetSeconds = seconds;
    notifyListeners();
  }

  void startCustomTimer() {
    if (_targetSeconds <= 0) {
      _targetSeconds = StyleSettings().defaultTimerDuration;
    }
    _seconds = _targetSeconds;
    startStopTimer();
  }
  
  void completeSession() {
    _totalSessions++;
    _currentStreak++;
    notifyListeners();
  }

  // Pet management methods
  void _checkAndUnlockPets() {
    for (final pet in allPets) {
      if (_level >= pet.unlockLevel && !_unlockedPets.contains(pet.id)) {
        _unlockedPets.add(pet.id);
        // Qui potresti aggiungere notifiche di sblocco
      }
    }
  }

  void setActivePet(String petId) {
    if (_unlockedPets.contains(petId)) {
      _activePetId = petId;
      notifyListeners();
    }
  }

  bool isPetUnlocked(String petId) {
    return _unlockedPets.contains(petId);
  }

  List<Pet> getUnlockedPets() {
    return allPets.where((pet) => _unlockedPets.contains(pet.id)).toList();
  }

  List<Pet> getLockedPets() {
    return allPets.where((pet) => !_unlockedPets.contains(pet.id)).toList();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
