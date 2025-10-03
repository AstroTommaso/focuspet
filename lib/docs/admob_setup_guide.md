# 💰 Guida Configurazione Google AdMob per StudyPet

## 🚀 Setup Iniziale

### 1. Crea Account AdMob
1. Vai su [admob.google.com](https://admob.google.com)
2. Accedi con il tuo account Google
3. Crea una nuova app chiamata "StudyPet"

### 2. Ottieni i tuoi Ad Unit IDs

#### Android:
- **App ID**: `ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX`
- **Banner ID**: `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX`
- **Interstitial ID**: `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX`

#### iOS:
- **App ID**: `ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX`
- **Banner ID**: `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX`
- **Interstitial ID**: `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX`

## 🔧 Configurazione Codice

### 1. Sostituisci Test IDs
Nel file `lib/services/ad_manager.dart`:

```dart
// Sostituisci questi con i tuoi veri IDs
static String get bannerAdUnitId {
  if (Platform.isAndroid) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo Android Banner ID
  } else if (Platform.isIOS) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo iOS Banner ID
  }
}

static String get interstitialAdUnitId {
  if (Platform.isAndroid) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo Android Interstitial ID
  } else if (Platform.isIOS) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX'; // Il tuo iOS Interstitial ID
  }
}
```

### 2. Aggiorna Android Manifest
In `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX"/>
```

### 3. Aggiorna iOS Info.plist
In `ios/Runner/Info.plist`:
```xml
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX</string>
```

## 🎯 Strategia Ads Implementata

### Banner Ads
- ✅ **Posizione**: Sotto l'header, discreto
- ✅ **Quando**: Dopo la prima sessione di studio
- ✅ **Frequenza**: Sempre visibile (non invadente)

### Interstitial Ads
- ✅ **Quando**: Ogni 3 stop del timer
- ✅ **Cooldown**: Minimo 3 minuti tra ads
- ✅ **Logica**: Non disturba l'esperienza utente

## 📊 Monetizzazione Intelligente

### Logica User-Friendly
```dart
// Non mostra ads troppo spesso
if (timeSinceLastAd.inMinutes < 3) return false;

// Solo dopo alcune interazioni
if (_timerStops >= 3) showAd();
```

### Posizionamento Strategico
- 🎯 **Banner**: Parte superiore, integrato nel design
- 🎯 **Interstitial**: Momenti naturali (fine sessione)
- 🎯 **Frequenza**: Bilanciata per non disturbare

## 🧪 Testing

### Test Ads (Attualmente Attivi)
- Banner: `ca-app-pub-3940256099942544/6300978111`
- Interstitial: `ca-app-pub-3940256099942544/1033173712`

### Come Testare
1. `flutter run` per avviare l'app
2. Inizia una sessione di studio
3. Ferma il timer 3 volte per vedere interstitial
4. Il banner appare dopo la prima sessione

## 💡 Ottimizzazioni Revenue

### 1. Ad Placement Ottimale
- Banner integrato nel design pixel-art
- Interstitial in momenti non critici
- Frequenza calibrata per UX positiva

### 2. Targeting Migliorato
- App educativa → CPM più alti
- Utenti engaged → migliori click-through rates
- Sessioni lunghe → più impression

### 3. Metriche da Monitorare
- **eCPM**: Revenue per 1000 impression
- **Fill Rate**: % di ads serviti
- **CTR**: Click-through rate
- **User Retention**: Impatto ads su retention

## 🚀 Go Live Checklist

- [ ] Sostituire tutti i test IDs con veri IDs
- [ ] Testare su dispositivi reali
- [ ] Verificare ads loading correttamente
- [ ] Monitorare crash reports
- [ ] Ottimizzare basandosi su metriche

## 📈 Revenue Stimate

### Potenziale Guadagno
- **Utenti attivi giornalieri**: 1000
- **Sessioni per utente**: 3
- **eCPM medio**: $2-5
- **Revenue stimato**: $6-15/giorno

### Crescita Scalabile
- Più utenti = più revenue
- Migliore engagement = CPM più alti
- Ottimizzazioni continue = crescita costante

**L'app è pronta per monetizzazione responsabile! 💰**

