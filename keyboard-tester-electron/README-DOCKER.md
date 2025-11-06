# Docker Build für Electron Keyboard Tester

## Übersicht

Diese Skripte ermöglichen es, die Electron-App in Docker zu bauen, **ohne Node.js oder Electron lokal zu installieren**.

## Verfügbare Build-Skripte

### 1. `build-docker-all-platforms.sh` (Empfohlen - Windows + Linux)
Baut die App für **Windows** und **Linux**. Nutzt Wine für Windows Cross-Compilation.

```bash
./build-docker-all-platforms.sh
```

**Output**:
- `dist/Keyboard Tester 1.0.0.exe` (~66 MB, Windows)
- `dist/Keyboard Tester-1.0.0-arm64.AppImage` (~99 MB, Linux)

### 2. `build-docker-windows.sh`
Baut nur die Windows .exe (portable, keine Installation nötig).

```bash
./build-docker-windows.sh
```

**Output**: `dist/Keyboard Tester 1.0.0.exe` (~66 MB)

### 3. `build-docker-linux.sh`
Baut nur für Linux (AppImage).

```bash
./build-docker-linux.sh
```

**Output**: `dist/Keyboard Tester-1.0.0-arm64.AppImage` (~99 MB)

## Voraussetzungen

- Docker installiert und laufend
- Keine weiteren Abhängigkeiten!

## Wie es funktioniert

### Windows Build
1. Docker lädt das `electronuserland/builder:wine` Image (enthält Wine für Windows Cross-Compilation)
2. Im Container werden npm Dependencies installiert
3. electron-builder baut die Windows .exe mit Wine
4. Die fertige .exe wird in `./dist/` gespeichert

### Linux Build
1. Docker lädt das `node:18` Image herunter (einmalig)
2. Im Container werden npm Dependencies installiert
3. electron-builder baut die AppImage
4. Die fertige App wird in `./dist/` gespeichert

## Ausgabedateien

Nach erfolgreichem Build (alle Plattformen):

```
dist/
├── Keyboard Tester 1.0.0.exe              # Windows (~66 MB, portable)
└── Keyboard Tester-1.0.0-arm64.AppImage   # Linux (~99 MB, portable)
```

## Vorteile

✅ Keine lokale Installation von Node.js nötig
✅ Saubere Build-Umgebung
✅ Reproduzierbare Builds
✅ Funktioniert auf jedem System mit Docker

## Hinweise

- **Erster Build**: Dauert länger, da Docker Images lädt
  - `electronuserland/builder:wine`: ~1.5 GB (für Windows)
  - `node:18`: ~500 MB (für Linux)
- **Weitere Builds**: Schneller, da Images gecacht werden
- **Größe**:
  - Windows .exe: ~66 MB (portable, keine Installation)
  - Linux AppImage: ~99 MB (portable, keine Installation)
- **Cross-Platform**: ✅ Windows und Linux funktionieren in Docker (mit Wine)
- **macOS Build**: Benötigt macOS-System (nicht in Linux-Docker möglich)

## Docker Images

| Skript | Docker Image | Größe | Zweck |
|--------|-------------|-------|-------|
| `build-docker-windows.sh` | `electronuserland/builder:wine` | ~1.5 GB | Windows Cross-Compilation |
| `build-docker-linux.sh` | `node:18` | ~500 MB | Linux Build |
| `build-docker-all-platforms.sh` | Beide | ~2 GB | Windows + Linux |

## Troubleshooting

**Problem**: "Docker is not running"
- **Lösung**: Starten Sie Docker Desktop

**Problem**: "Permission denied"
- **Lösung**: `chmod +x build-docker-*.sh`

**Problem**: "Platform mismatch warning"
- **Info**: Kann ignoriert werden. Wine-Image ist für amd64, funktioniert aber mit Emulation

**Problem**: Build dauert sehr lange
- **Lösung**: Erster Build lädt große Images. Weitere Builds sind schneller (Cache).
