# Keyboard Tester - Finale Releases

## ✅ Alle Builds erfolgreich abgeschlossen!

### 📦 Release-Struktur

```
releases/
├── electron/
│   ├── windows/
│   │   └── Keyboard Tester 1.0.0.exe             (66 MB)
│   ├── linux/
│   │   └── Keyboard Tester-1.0.0-arm64.AppImage  (99 MB)
│   └── macos/
│       └── Keyboard Tester-1.0.0-arm64.dmg       (89 MB)
│
└── tauri/
    ├── windows/                                    (Build auf Windows)
    │   └── [.msi / .exe werden hier erstellt]
    ├── linux/
    │   └── Keyboard Tester_1.0.0_aarch64.AppImage  (91 MB)
    └── macos/
        └── Keyboard Tester.app                     (5.0 MB)
```

## 📊 Größenvergleich

| Plattform | Electron | Tauri | Differenz | Tauri Status |
|-----------|----------|-------|-----------|--------------|
| **Windows** | 66 MB | ~5-10 MB* | ~-85%* | ⚠️ Nur auf Windows baubar |
| **Linux** | 99 MB | 91 MB | -8% | ✅ Docker-Build verfügbar |
| **macOS** | 89 MB | 5 MB | **-94%** 🎉 | ✅ Lokal gebaut |

*Geschätzt basierend auf macOS-Größe, tatsächliche Größe kann variieren

## 🚀 Build-Methoden

### Electron (Docker + Lokal)

| Plattform | Methode | Skript | Status |
|-----------|---------|--------|--------|
| Windows | Docker (Wine) | `build-docker-windows.sh` | ✅ |
| Linux | Docker | `build-docker-linux.sh` | ✅ |
| macOS | Lokal | `build-macos.sh` | ✅ |

### Tauri (Docker + Lokal)

| Plattform | Methode | Skript | Status |
|-----------|---------|--------|--------|
| Windows | Lokal (nur auf Windows) | `build-windows.sh` / `build-windows.bat` | ⚠️ Vorbereitet |
| Linux | Docker (Rust) | `build-docker-linux.sh` | ✅ |
| macOS | Lokal (nur auf Mac) | `build-macos.sh` | ✅ |

**Wichtig**: Tauri Windows-Builds können nur auf einem Windows-PC erstellt werden, da:
- WebView2 Windows-spezifisch ist
- MSVC-Toolchain benötigt wird
- Keine Cross-Compilation möglich

**Alternative für Windows**: Nutzen Sie den Electron-Build (`build-docker-windows.sh`)

## 🎯 Features aller Builds

Alle Executables beinhalten:
- ✅ Vollständiges QWERTZ-Layout
- ✅ Farbcodierte Tastatur (Rot/Gelb/Grün)
- ✅ **Korrigierte Legende** mit farbigen Kästchen
- ✅ Reset-Funktion
- ✅ Portable (keine Installation erforderlich)

## 📝 Quell-Datei

**Wichtig**: Alle Builds verwenden die **gleiche** HTML-Datei:

```
keyboard-tester.html  ← Zentrale Source (nur diese editieren!)
```

Build-Skripte kopieren diese Datei automatisch vor jedem Build.

## 🐳 Build-Technologien

### Electron Builds
- **Windows**: `electronuserland/builder:wine` Docker Image
- **Linux**: `node:18` Docker Image
- **macOS**: Lokaler Build mit Node.js

### Tauri Builds
- **Linux**: `rust:1.91` Docker Image + WebKit2GTK
- **macOS**: Lokaler Build mit Rust (aus existierendem Cache)

## 💾 Git-Integration

Alle Releases werden in Git versioniert:

```bash
git add releases/
git commit -m "Add keyboard tester releases"
```

**Versioniert** (in Git):
- ✅ `releases/electron/**/*.{exe,dmg,AppImage}`
- ✅ `releases/tauri/**/*.{app,AppImage}`
- ✅ `keyboard-tester.html` (Source)
- ✅ Build-Skripte
- ✅ Dokumentation

**Nicht versioniert** (in .gitignore):
- ❌ `node_modules/`
- ❌ `dist/` (temporäre Build-Artefakte)
- ❌ `src-tauri/target/` (Rust Build-Cache)
- ❌ Kopien von index.html in Unterordnern

## 🔧 Build-Zeiten

| Build | Dauer | Hinweis |
|-------|-------|---------|
| Electron Windows | ~2-3 min | Wine Download beim ersten Mal |
| Electron Linux | ~1-2 min | Schnell |
| Electron macOS | ~2-3 min | Erfordert macOS |
| Tauri Linux | ~5-10 min | Rust-Compilation beim ersten Mal |
| Tauri macOS | ~1-2 min | Mit Cache, erfordert macOS + Rust |

## 📖 Verwendung

### Für End-Nutzer

**Windows**:
```
Doppelklick auf: releases/electron/windows/Keyboard Tester 1.0.0.exe
```

**Linux** (Electron):
```bash
chmod +x "releases/electron/linux/Keyboard Tester-1.0.0-arm64.AppImage"
./releases/electron/linux/Keyboard\ Tester-1.0.0-arm64.AppImage
```

**Linux** (Tauri, kleiner):
```bash
chmod +x "releases/tauri/linux/Keyboard Tester_1.0.0_aarch64.AppImage"
./releases/tauri/linux/Keyboard\ Tester_1.0.0_aarch64.AppImage
```

**macOS** (Electron):
```bash
open "releases/electron/macos/Keyboard Tester-1.0.0-arm64.dmg"
```

**macOS** (Tauri, viel kleiner):
```bash
open "releases/tauri/macos/Keyboard Tester.app"
```

### Für Entwickler (Neu bauen)

**Alle Electron-Plattformen gleichzeitig**:
```bash
cd keyboard-tester-electron
./build-docker-all-platforms.sh
```

**Einzelne Plattformen**:
```bash
# Windows
cd keyboard-tester-electron
./build-docker-windows.sh

# Linux (Electron)
cd keyboard-tester-electron
./build-docker-linux.sh

# Linux (Tauri)
cd keyboard-tester-tauri
./build-docker-linux.sh

# macOS (benötigt Mac)
cd keyboard-tester-electron
./build-macos.sh
```

## 🎨 Änderungen in dieser Version

1. ✅ **Legende korrigiert**: Kästchen zeigen jetzt Farben (Rot/Gelb/Grün)
2. ✅ **Neue Release-Struktur**: `releases/electron/` und `releases/tauri/`
3. ✅ **Zentrale Source**: Nur eine `keyboard-tester.html`
4. ✅ **Automatische Kopien**: Build-Skripte kopieren HTML vor jedem Build
5. ✅ **macOS Build-Skripte**: Für beide Technologien hinzugefügt
6. ✅ **Icons für Tauri**: Erstellt und konfiguriert

## 🧹 Aufräumen

Nach dem Build können Sie temporäre Dateien löschen:

```bash
# Docker Images löschen (spart ~3 GB)
docker system prune -a

# Build-Artefakte löschen (bleiben in releases/)
cd keyboard-tester-electron && rm -rf dist/ node_modules/
cd keyboard-tester-tauri && rm -rf src-tauri/target/ node_modules/
```

**Wichtig**: Die Releases in `releases/` bleiben erhalten!

## 🌟 Empfehlung

| Anwendungsfall | Empfohlen |
|----------------|-----------|
| **Windows-Nutzer** | `releases/electron/windows/*.exe` (66 MB) |
| **Linux-Nutzer** | `releases/tauri/linux/*.AppImage` (91 MB, kleiner) |
| **macOS-Nutzer** | `releases/tauri/macos/*.app` (5 MB, **viel** kleiner!) |
| **Schnelltest** | `keyboard-tester.html` (50 KB, im Browser) |

## 📚 Weitere Dokumentation

- `BUILD-STRUCTURE.md` - Build-System erklärt
- `README.md` - Haupt-Übersicht
- `keyboard-tester-electron/README-DOCKER.md` - Electron Docker-Builds
- `keyboard-tester-tauri/README-DOCKER.md` - Tauri Docker-Builds

---

**Alle Builds erfolgreich! Bereit für Distribution.** ✅
