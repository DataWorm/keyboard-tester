# Keyboard Tester

Eine Anwendung zum Testen aller Tastaturtasten. Verfügbar als Web-App und Desktop-Anwendung.

## 🌐 Web-Version

Die einfachste Variante - keine Installation erforderlich!

### Verwendung

Öffnen Sie einfach die Datei `keyboard-tester.html` in Ihrem Browser (Doppelklick oder Rechtsklick → "Öffnen mit" → Browser).

### Features
- ✅ Funktioniert in jedem modernen Browser
- ✅ Keine Installation nötig
- ✅ Sofort einsatzbereit
- ⚠️ Einige Systemtasten werden möglicherweise vom Browser/OS abgefangen (z.B. Windows-Taste, einige F-Tasten)

### Tastaturabdeckung (Web)
- ✅ Alle Buchstaben, Zahlen, Satzzeichen
- ✅ Pfeiltasten
- ✅ Modifier-Tasten (Ctrl, Alt, Shift)
- ✅ Die meisten F-Tasten (mit preventDefault)
- ❌ Windows/Cmd-Taste (wird vom OS abgefangen)
- ❌ Alt+F4, Cmd+Q (Systemfunktionen)

## 💻 Desktop-Version (Electron)

Für maximale Tastaturabdeckung und professionelle Nutzung.

### Installation & Start

```bash
cd keyboard-tester-electron
npm install
npm start
```

### Portable Executables erstellen

```bash
# Alle Plattformen
npm run build:all
# oder
./build-all.sh        # Linux/macOS
build-all.bat         # Windows

# Einzelne Plattformen
npm run package:win   # Windows Portable .exe
npm run package:mac   # macOS .dmg
npm run package:linux # Linux AppImage
```

### Features
- ✅ Bessere Erfassung von Sondertasten
- ✅ Vollbild-Modus
- ✅ Portable Executables (keine Installation nötig)
- ✅ Plattformübergreifend (Windows, macOS, Linux)
- ✅ Professionelles Erscheinungsbild

Siehe [keyboard-tester-electron/README.md](keyboard-tester-electron/README.md) für Details.

## 🚀 Alternative: Tauri (Empfehlung für kleine Dateigröße)

Falls Sie eine noch kleinere Desktop-App möchten (3-10 MB statt 100-200 MB):

### Vorteile von Tauri
- Sehr kleine Dateigröße (nutzt System-Webview statt Chromium)
- Gleicher Frontend-Code (HTML/CSS/JS)
- Portable Executables
- Plattformübergreifend

### Setup (falls gewünscht)
```bash
# Rust installieren (einmalig)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Tauri-App erstellen
npm create tauri-app
# Dann HTML/CSS/JS Code übernehmen
```

## 📊 Vergleich der Optionen

| Feature | Web | Electron | Tauri |
|---------|-----|----------|-------|
| Installation | Keine | npm | Rust + npm |
| Dateigröße | ~50 KB | 100-200 MB | 3-10 MB |
| Tastaturabdeckung | 90% | 95%+ | 95%+ |
| Plattformen | Alle (Browser) | Win/Mac/Linux | Win/Mac/Linux |
| Portabel | Ja | Ja | Ja |
| Entwicklung | Sofort | Mittel | Komplex |

## 🎯 Verwendung

1. App öffnen (Web oder Desktop)
2. Alle Tasten nacheinander drücken
3. **Rot**: Taste noch nicht getestet
4. **Gelb**: Taste wird gerade gedrückt
5. **Grün**: Taste funktioniert ✅
6. Wenn alle Tasten grün sind → Tastatur funktioniert einwandfrei!

## 🐳 Docker Builds (Keine lokale Installation!)

**Neu!** Bauen Sie Windows und Linux Apps **ohne Node.js oder Rust lokal zu installieren**:

```bash
# Windows + Linux gleichzeitig
cd keyboard-tester-electron
./build-docker-all-platforms.sh

# Nur Windows .exe
./build-docker-windows.sh

# Nur Linux AppImage
./build-docker-linux.sh
```

**Output**:
- `dist/Keyboard Tester 1.0.0.exe` (66 MB, Windows portable)
- `dist/Keyboard Tester-1.0.0-arm64.AppImage` (99 MB, Linux portable)

Siehe [keyboard-tester-electron/README-DOCKER.md](keyboard-tester-electron/README-DOCKER.md) für Details.

## 💡 Empfehlung

- **Schneller Test**: Web-Version (`keyboard-tester.html`)
- **Professionelle Nutzung mit Docker**: Electron Docker-Build (Windows + Linux)
- **Professionelle Nutzung lokal**: Electron Desktop-App
- **Minimale Dateigröße**: Tauri (bei Bedarf)

## 📝 Technische Details

- **Layout**: QWERTZ (Deutsch)
- **Frontend**: Vanilla JavaScript, CSS3, HTML5
- **Desktop**: Electron 28.x
- **Build**: electron-builder
