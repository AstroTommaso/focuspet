# 🎮 Guida Integrazione GIF per StudyPet

## 📁 Struttura File GIF

Crea la cartella `assets/gifs/` e aggiungi le seguenti GIF:

```
assets/
  gifs/
    pig.gif          # Maialino (starter)
    cat.gif          # Gattino
    dog.gif          # Cagnolino
    rabbit.gif       # Coniglio
    hamster.gif      # Criceto
    owl.gif          # Gufo
    fox.gif          # Volpe
    bear.gif         # Orsetto
    penguin.gif      # Pinguino
    turtle.gif       # Tartaruga
    wolf.gif         # Lupo
    eagle.gif        # Aquila
    lion.gif         # Leone
    elephant.gif     # Elefante
    panda.gif        # Panda
    dragon.gif       # Drago
    phoenix.gif      # Fenice
    unicorn.gif      # Unicorno
    crystal.gif      # Cristallo
    cosmic.gif       # Cosmico
```

## 🔧 Integrazione nel Codice

### 1. Aggiorna pubspec.yaml
```yaml
flutter:
  assets:
    - assets/images/
    - assets/gifs/    # Aggiungi questa riga
```

### 2. Sostituisci PetGifWidget
Nel file `lib/widgets/pet_gif_widget.dart`, sostituisci il placeholder con:

```dart
// Sostituire il Container placeholder con:
Image.asset(
  gifPath,
  width: width,
  height: height,
  fit: BoxFit.cover,
  color: isUnlocked ? null : Colors.grey,
  colorBlendMode: isUnlocked ? null : BlendMode.saturation,
)
```

### 3. Aggiorna GameState
Nel file `lib/models/game_state.dart`, modifica il getter `petImage`:

```dart
String get petImage {
  final activePet = allPets.firstWhere(
    (pet) => pet.id == _activePetId,
    orElse: () => allPets.first,
  );
  return activePet.gifPath; // Usa direttamente il path della GIF
}
```

### 4. Usa PetGifWidget nelle schermate
Sostituisci `Image.asset()` con `PetGifWidget()` in:
- `HomeScreen` per il pet principale
- `PetsScreen` per le anteprime
- `EvolutionScreen` per le evoluzioni

## 🎨 Specifiche GIF

- **Dimensioni**: 120x120px (ottimali)
- **Frame Rate**: 12-15 FPS
- **Durata**: 2-4 secondi loop
- **Stile**: Pixel art 8-bit/16-bit
- **Colori**: Palette limitata per stile retro

## 🚀 Animazioni Speciali

### Pet Attivo (HomeScreen)
```dart
AnimatedPetWidget(
  gifPath: gameState.activePet.gifPath,
  size: 120,
  isActive: true, // Aggiunge effetto pulsante
)
```

### Effetti di Sblocco
Quando un pet viene sbloccato, puoi aggiungere:
- Effetto fade-in
- Particelle scintillanti
- Suono di sblocco

## 📱 Performance

Le GIF sono ottimizzate per:
- ✅ Memoria limitata
- ✅ Batteria efficiente  
- ✅ Caricamento veloce
- ✅ Smooth animations

## 🎯 Prossimi Step

1. **Aggiungi le GIF** nella cartella assets/gifs/
2. **Aggiorna pubspec.yaml** con il path delle GIF
3. **Sostituisci i placeholder** nei widget
4. **Testa le performance** su dispositivi reali
5. **Ottimizza** se necessario

L'app è **completamente pronta** per le GIF! 🎉
