# Keyboard Tester - Tauri App

Ultra-leichte Desktop-Anwendung zum Testen aller Tastaturtasten.

## Features

- **Extrem klein**: Nur ~5 MB (vs. 89 MB bei Electron!)
- Nutzt System-Webview statt Chromium
- Gleicher Frontend-Code wie Web/Electron Version
- Vollständiges QWERTZ-Layout
- Farb-Codierung: Rot (nicht getestet), Gelb (gedrückt), Grün (funktioniert)
- Vollbild-Modus

## Voraussetzungen

### Zum Ausführen
- macOS: Keine zusätzlichen Abhängigkeiten
- Linux: WebKit2GTK (meistens bereits installiert)
- Windows: WebView2 (wird automatisch installiert falls nicht vorhanden)

### Zum Bauen
- Node.js (Version 16+)
- Rust (neueste stabile Version)

## Installation

### 1. Rust installieren (einmalig)

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source "$HOME/.cargo/env"
```

### 2. Dependencies installieren

```bash
npm install
```

## Entwicklung

```bash
npm run dev
```

## Production Build

```bash
npm run build
```

Die fertige App befindet sich in:
- **macOS**: `src-tauri/target/release/bundle/macos/Keyboard Tester.app`
- **Windows**: `src-tauri/target/release/bundle/msi/` oder `bundle/nsis/`
- **Linux**: `src-tauri/target/release/bundle/appimage/` oder `bundle/deb/`

## Vergleich: Tauri vs. Electron

| Merkmal | Tauri | Electron |
|---------|-------|----------|
| Größe | ~5 MB | ~89 MB |
| Engine | System WebView | Chromium |
| RAM | Niedriger | Höher |
| Startup | Schneller | Langsamer |
| Build Zeit | Langsamer (Rust) | Schneller |

## Verwendung

1. App starten
2. Alle Tasten nacheinander drücken
3. **Rot**: Taste noch nicht getestet
4. **Gelb**: Taste wird gerade gedrückt
5. **Grün**: Taste funktioniert ✅
6. Wenn alle Tasten grün sind → Tastatur funktioniert einwandfrei!

## Portable Executable

Die .app/.exe/.AppImage kann direkt kopiert und ausgeführt werden - keine Installation nötig!

## Rust wieder deinstallieren

Falls Sie Rust nur für dieses Projekt installiert haben:

```bash
rustup self uninstall
```

## Technische Details

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Backend**: Rust (Tauri 2.0)
- **Layout**: QWERTZ (Deutsch)
- **Webview**: WKWebView (macOS), WebView2 (Windows), WebKitGTK (Linux)
