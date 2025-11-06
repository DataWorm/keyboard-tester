# Keyboard Tester - Electron App

Eine Desktop-Anwendung zum Testen aller Tastaturtasten.

## Features

- Visuelle Darstellung einer QWERTZ-Tastatur
- Farb-Codierung: Rot (nicht getestet), Gelb (gedrückt), Grün (funktioniert)
- Erfasst auch F-Tasten und Sondertasten
- Vollbild-Modus verfügbar
- Plattformübergreifend (Windows, macOS, Linux)

## Installation & Start

### Voraussetzungen
- Node.js (Version 16 oder höher)
- npm

### Entwicklungsmodus

```bash
# Dependencies installieren
npm install

# App starten
npm start
```

## Portable Executables erstellen

### Alle Plattformen bauen

```bash
# Einmalig: Dependencies installieren
npm install

# Build-Script ausführen (erstellt portable Apps für alle Plattformen)
npm run build:all
```

Die fertigen Apps befinden sich dann im `dist/` Ordner:
- **Windows**: `dist/Keyboard Tester-1.0.0.exe` (Portable, keine Installation nötig)
- **macOS**: `dist/Keyboard Tester-1.0.0.dmg`
- **Linux**: `dist/Keyboard Tester-1.0.0.AppImage` (Portable, keine Installation nötig)

### Einzelne Plattformen

```bash
# Nur Windows (Portable .exe)
npm run package:win

# Nur macOS (.dmg)
npm run package:mac

# Nur Linux (AppImage)
npm run package:linux
```

## Verwendung

1. App starten
2. Alle Tasten nacheinander drücken
3. Wenn alle Tasten grün sind, funktioniert die Tastatur einwandfrei
4. Mit "Zurücksetzen" kann der Test neu gestartet werden

## Hinweise

- **Windows Portable**: Die .exe kann direkt ausgeführt werden, keine Installation erforderlich
- **Linux AppImage**: Datei ausführbar machen: `chmod +x Keyboard*.AppImage`, dann starten
- **macOS**: Möglicherweise muss die App in den Sicherheitseinstellungen erlaubt werden

## Technische Details

- Electron für Desktop-Funktionalität
- Vanilla JavaScript (kein Framework)
- QWERTZ Layout (Deutsch)
