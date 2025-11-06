# Tauri Windows - Build-Status

## ⚠️ Wichtiger Hinweis

**Tauri Windows-Builds können NUR auf Windows erstellt werden.**

Cross-Compilation von macOS oder Linux nach Windows ist bei Tauri nicht möglich, da:
- WebView2 (Edge WebView) Windows-spezifisch ist
- MSVC-Toolchain (Visual Studio Build Tools) erforderlich ist
- Windows-API-Dependencies zur Build-Zeit benötigt werden
- Rust Cross-Compilation für Windows GUI-Apps komplex ist

## ✅ Vorbereitet

Die Build-Infrastruktur für Tauri Windows ist **vollständig vorbereitet**:

### Dateien erstellt:
- ✅ `build-windows.sh` - Bash-Skript für Git Bash/WSL
- ✅ `build-windows.bat` - Batch-Skript für CMD/PowerShell
- ✅ `src-tauri/tauri.conf.json` - Konfiguriert für Windows (`msi`, `nsis` targets)
- ✅ `src-tauri/icons/` - Icons vorhanden
- ✅ `releases/tauri/windows/` - Verzeichnis angelegt

### Build-Skripte Features:
- ✅ Prüft ob Rust installiert ist
- ✅ Prüft ob Node.js installiert ist
- ✅ Kopiert automatisch neueste `keyboard-tester.html`
- ✅ Installiert Dependencies
- ✅ Baut .msi und .exe Installer
- ✅ Kopiert fertige Builds nach `releases/tauri/windows/`

## 📋 Anleitung zum Bauen (auf Windows)

### Voraussetzungen installieren

1. **Rust installieren:**
   ```
   https://rustup.rs/
   ```
   - Installiert automatisch MSVC Build Tools
   - Nach Installation: Terminal neu starten

2. **Node.js installieren:**
   ```
   https://nodejs.org/
   ```
   - LTS-Version empfohlen

### Build ausführen

**Option 1: Git Bash / WSL:**
```bash
cd keyboard-tester-tauri
./build-windows.sh
```

**Option 2: CMD / PowerShell:**
```batch
cd keyboard-tester-tauri
build-windows.bat
```

### Erwartete Ausgabe

Nach erfolgreichem Build:
```
releases/tauri/windows/
├── Keyboard Tester_1.0.0_x64_en-US.msi    (MSI Installer)
└── Keyboard Tester_1.0.0_x64-setup.exe    (NSIS Installer)
```

Geschätzte Größe: **5-10 MB** (ähnlich wie macOS)

## 🔄 Alternative: Electron für Windows

Falls Sie keinen Windows-PC haben:

```bash
cd keyboard-tester-electron
./build-docker-windows.sh
```

Erstellt:
- `releases/electron/windows/Keyboard Tester 1.0.0.exe` (66 MB)
- ✅ Funktioniert in Docker (keine Windows-Installation nötig)

## 📊 Vergleich

| Aspekt | Tauri Windows | Electron Windows |
|--------|---------------|------------------|
| **Größe** | ~5-10 MB | 66 MB |
| **Build-Ort** | Nur Windows | Docker (überall) |
| **Technologie** | WebView2 (Edge) | Chromium |
| **Installation** | WebView2 benötigt* | Alles enthalten |

*WebView2 ist auf Windows 10/11 meist vorinstalliert

## 🎯 Empfehlung

**Für maximale Flexibilität:**
- Nutzen Sie Electron für Windows (Docker-Build)
- Nutzen Sie Tauri für macOS/Linux (viel kleiner)

**Wenn Sie Windows haben:**
- Bauen Sie Tauri Windows für kleinere Dateigröße
- Folgen Sie der Anleitung oben

## 📖 Weitere Dokumentation

- `keyboard-tester-tauri/README-DOCKER.md` - Vollständige Build-Anleitung
- `FINAL-RELEASES.md` - Übersicht aller Builds
- `BUILD-STRUCTURE.md` - Build-System Dokumentation

---

**Status**: ⚠️ Vorbereitet, Build auf Windows-PC erforderlich
