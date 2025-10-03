import 'package:flutter/material.dart';

class StyleSettings extends ChangeNotifier {
  static final StyleSettings _instance = StyleSettings._internal();
  factory StyleSettings() => _instance;
  StyleSettings._internal();

  // Colori disponibili
  static const List<Color> availableBackgrounds = [
    Color(0xFF9BD8F3), // Azzurro originale
    Color(0xFFFFB6C1), // Rosa chiaro
    Color(0xFF98FB98), // Verde chiaro
    Color(0xFFDDA0DD), // Viola chiaro
    Color(0xFFFFA07A), // Arancione chiaro
    Color(0xFF87CEEB), // Celeste
    Color(0xFFFFE4B5), // Giallo chiaro
    Color(0xFFB0E0E6), // Azzurro polvere
  ];

  static const List<Color> availableTimerColors = [
    Color(0xFF7EDB8A), // Verde originale
    Color(0xFF6AD1F3), // Azzurro
    Color(0xFFE77AB5), // Rosa
    Color(0xFFFFD700), // Oro
    Color(0xFFFF6347), // Rosso pomodoro
    Color(0xFF9370DB), // Viola medio
    Color(0xFF32CD32), // Verde lime
    Color(0xFFFF69B4), // Rosa shocking
  ];

  static const List<int> availableTimerDurations = [
    300,   // 5 minuti
    600,   // 10 minuti
    900,   // 15 minuti
    1200,  // 20 minuti
    1500,  // 25 minuti (Pomodoro)
    1800,  // 30 minuti
    2700,  // 45 minuti
    3600,  // 1 ora
  ];

  // Impostazioni correnti
  Color _backgroundColor = availableBackgrounds[0];
  Color _timerColor = availableTimerColors[0];
  int _defaultTimerDuration = 1500; // 25 minuti default

  // Getters
  Color get backgroundColor => _backgroundColor;
  Color get timerColor => _timerColor;
  int get defaultTimerDuration => _defaultTimerDuration;

  // Setters
  void setBackgroundColor(Color color) {
    _backgroundColor = color;
    notifyListeners();
  }

  void setTimerColor(Color color) {
    _timerColor = color;
    notifyListeners();
  }

  void setDefaultTimerDuration(int seconds) {
    _defaultTimerDuration = seconds;
    notifyListeners();
  }

  // Utility methods
  String formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    if (minutes < 60) {
      return '${minutes}m';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      return '${hours}h ${remainingMinutes}m';
    }
  }

  int getBackgroundIndex() {
    return availableBackgrounds.indexOf(_backgroundColor);
  }

  int getTimerColorIndex() {
    return availableTimerColors.indexOf(_timerColor);
  }

  int getTimerDurationIndex() {
    return availableTimerDurations.indexOf(_defaultTimerDuration);
  }
}

