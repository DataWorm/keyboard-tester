# Build-Anleitung für Tauri Keyboard Tester

## Übersicht

Tauri-Builds für verschiedene Plattformen:
- **Linux**: Docker-Build möglich (ohne lokale Installation)
- **macOS**: Lokaler Build erforderlich (nur auf Mac)
- **Windows**: Lokaler Build erforderlich (nur auf Windows)

## Build-Skripte

### Linux: `build-docker-linux.sh` (Docker)
Baut die App für Linux (AppImage und .deb) **ohne lokale Installation**.

```bash
./build-docker-linux.sh
```

**Output**:
- AppImage: ~91 MB
- .deb Package

**Warnung**: Erster Build dauert 5-10 Minuten, da Rust ~461 Dependencies kompilieren muss!

### macOS: `build-macos.sh` (Lokal)
Baut die App für macOS - **nur auf einem Mac möglich**.

```bash
./build-macos.sh
```

**Voraussetzungen**:
- macOS Computer
- Rust installiert: `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`
- Node.js installiert: `brew install node`

**Output**:
- Keyboard Tester.app (~5 MB, sehr klein!)

### Windows: `build-windows.sh` / `build-windows.bat` (Lokal)
Baut die App für Windows - **nur auf Windows möglich**.

```bash
# Auf Windows (Git Bash / WSL):
./build-windows.sh

# Auf Windows (CMD / PowerShell):
build-windows.bat
```

**Voraussetzungen**:
- Windows Computer
- Rust installiert: https://rustup.rs/
- Node.js installiert: https://nodejs.org/
- Visual Studio Build Tools (automatisch mit Rust installiert)

**Output**:
- .msi Installer
- .exe (NSIS Installer)

**Hinweis**: Windows-Builds können NICHT cross-compiled werden (keine Docker-Option)!

## Voraussetzungen

- Docker installiert und laufend
- Keine weiteren Abhängigkeiten!
- Geduld für den ersten Build 😊

## Wie es funktioniert

1. Docker lädt das `rust:1.91` Image herunter (einmalig, ~1.5 GB)
2. Node.js und Tauri-Abhängigkeiten werden installiert
3. Rust kompiliert die App (dauert beim ersten Mal!)
4. Die fertige App wird in `src-tauri/target/release/bundle/` gespeichert

## Ausgabedateien

Nach erfolgreichem Build:

```
src-tauri/target/release/bundle/
├── appimage/
│   └── keyboard-tester_1.0.0_arm64.AppImage  # ~5-8 MB
└── deb/
    └── keyboard-tester_1.0.0_arm64.deb       # ~3-5 MB
```

## Vorteile

✅ Keine lokale Installation von Rust nötig
✅ Keine lokale Installation von Node.js nötig
✅ **Ultra-kleine App**: 5 MB statt 99 MB (Electron)
✅ Saubere Build-Umgebung
✅ Reproduzierbare Builds

## Build-Cache

Der Rust-Build-Cache wird in `src-tauri/target/` gespeichert:
- **Erster Build**: 5-10 Minuten (kompiliert alle Dependencies)
- **Weitere Builds**: 30-60 Sekunden (nutzt Cache)

## Vergleich: Tauri vs. Electron

| Merkmal | Tauri (Docker) | Electron (Docker) |
|---------|----------------|-------------------|
| Erste Build-Zeit | 5-10 min | 1-2 min |
| Weitere Builds | 30-60 sec | 30-60 sec |
| Output-Größe | **5 MB** | 99 MB |
| Docker Image | 1.5 GB | 500 MB |
| Engine | System WebView | Chromium |

## Troubleshooting

**Problem**: "Docker is not running"
- **Lösung**: Starten Sie Docker Desktop

**Problem**: "Permission denied"
- **Lösung**: `chmod +x build-docker-linux.sh`

**Problem**: Build dauert sehr lange
- **Lösung**: Das ist normal beim ersten Build! Rust muss viele Crates kompilieren.

**Problem**: "Unable to locate package libwebkit2gtk-4.0-dev"
- **Lösung**: Skript nutzt jetzt `libwebkit2gtk-4.1-dev` (fixed)

## Warum dauert der Tauri-Build so lange?

Rust ist eine kompilierte Sprache und muss beim ersten Build:
- 461 Dependencies herunterladen
- Jede Dependency kompilieren
- Die App mit LTO (Link Time Optimization) optimieren

**Aber**: Die fertige App ist 95% kleiner als Electron! 🎉

## Hinweise

- Der Build-Cache (src-tauri/target/) kann mehrere GB groß werden
- Nach dem Build können Sie den Cache löschen um Platz zu sparen:
  ```bash
  rm -rf src-tauri/target/
  ```
- Für Cross-Platform Builds (macOS, Windows) benötigen Sie spezielle Docker-Images
