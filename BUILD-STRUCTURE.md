# Build-Struktur - Keyboard Tester

## 🎯 Zentrale Source-Datei

**Wichtig**: Es gibt jetzt nur noch **eine** zentrale HTML-Datei:

```
keyboard-tester.html  ← Einzige Source-Datei (immer hier editieren!)
```

Alle Build-Skripte kopieren diese Datei automatisch vor dem Build. **Editieren Sie nie die Kopien in den Unterverzeichnissen!**

## 📁 Projekt-Struktur

```
keyboard-tester-tauri/
├── keyboard-tester.html              ← Zentrale Source-Datei
│
├── releases/                          ← Fertige Executables (Git ✓)
│   ├── windows/
│   │   └── Keyboard Tester 1.0.0.exe
│   ├── linux/
│   │   └── Keyboard Tester-*.AppImage
│   └── macos/
│       └── Keyboard Tester.app
│
├── keyboard-tester-electron/
│   ├── index.html                     ← Kopie (automatisch erstellt)
│   ├── package.json                   (Git ✓)
│   ├── main.js                        (Git ✓)
│   ├── build-docker-windows.sh        (Git ✓)
│   ├── build-docker-linux.sh          (Git ✓)
│   ├── build-docker-all-platforms.sh  (Git ✓)
│   ├── build-macos.sh                 (Git ✓)
│   ├── node_modules/                  (Git ✗)
│   ├── dist/                          (Git ✗)
│   └── .gitignore                     (Git ✓)
│
└── keyboard-tester-tauri/
    ├── public/index.html              ← Kopie (automatisch erstellt)
    ├── package.json                   (Git ✓)
    ├── src-tauri/                     (Git ✓)
    ├── build-docker-linux.sh          (Git ✓)
    ├── build-macos.sh                 (Git ✓)
    ├── public/                        (Git ✗)
    ├── node_modules/                  (Git ✗)
    ├── src-tauri/target/              (Git ✗)
    └── .gitignore                     (Git ✓)
```

## 🔨 Build-Ablauf

### 1. HTML wird automatisch kopiert

Jedes Build-Skript kopiert **automatisch** `keyboard-tester.html`:

```bash
# Electron
keyboard-tester.html → keyboard-tester-electron/index.html

# Tauri
keyboard-tester.html → keyboard-tester-tauri/public/index.html
```

### 2. Build im Container/Lokal

Der Build läuft in Docker oder lokal (je nach Plattform).

### 3. Executable nach releases/

Fertige Apps werden automatisch nach `releases/` kopiert:

```
releases/
├── windows/Keyboard Tester 1.0.0.exe
├── linux/Keyboard Tester-*.AppImage
└── macos/Keyboard Tester.app
```

## 🚀 Build-Befehle

### Electron

```bash
cd keyboard-tester-electron

# Windows (Docker)
./build-docker-windows.sh

# Linux (Docker)
./build-docker-linux.sh

# Beide (Docker)
./build-docker-all-platforms.sh

# macOS (lokal, nur auf Mac)
./build-macos.sh
```

### Tauri

```bash
cd keyboard-tester-tauri

# Linux (Docker)
./build-docker-linux.sh

# macOS (lokal, nur auf Mac)
./build-macos.sh
```

## 📝 Git-Verhalten

### Was wird versioniert (✓ in Git)?

- ✅ `keyboard-tester.html` (zentrale Source)
- ✅ `package.json`, `Cargo.toml` (Dependencies)
- ✅ `main.js`, `src-tauri/src/` (Source Code)
- ✅ `build-*.sh` (Build-Skripte)
- ✅ `README*.md`, `.gitignore`
- ✅ **`releases/`** (fertige Executables!)

### Was wird NICHT versioniert (✗ nicht in Git)?

- ❌ `node_modules/` (wird von npm installiert)
- ❌ `dist/` (temporäre Build-Artefakte)
- ❌ `src-tauri/target/` (temporäre Rust-Builds)
- ❌ `index.html` in Unterordnern (wird vor jedem Build kopiert)
- ❌ `public/` in Tauri (wird vor jedem Build erstellt)

## ⚙️ Workflow

### Änderungen an der App

1. **Editieren**: Nur `keyboard-tester.html` bearbeiten
2. **Testen**: Im Browser öffnen
3. **Bauen**: Build-Skript ausführen
4. **Commit**: Git committed automatisch die richtige Datei

### Neue Builds erstellen

```bash
# Windows + Linux gleichzeitig
cd keyboard-tester-electron
./build-docker-all-platforms.sh

# Fertige Executables sind in:
# releases/windows/Keyboard Tester 1.0.0.exe
# releases/linux/Keyboard Tester-*.AppImage
```

### macOS Builds (nur auf Mac)

```bash
# Electron
cd keyboard-tester-electron
./build-macos.sh

# Tauri (kleiner!)
cd keyboard-tester-tauri
./build-macos.sh

# Fertige App in:
# releases/macos/Keyboard Tester.app
```

## 🐳 Docker vs. Lokal

| Plattform | Electron | Tauri | Benötigt |
|-----------|----------|-------|----------|
| **Windows** | Docker ✅ | ❌ | Docker |
| **Linux** | Docker ✅ | Docker ✅ | Docker |
| **macOS** | Lokal ⚠️ | Lokal ⚠️ | macOS + Node/Rust |

**Warum kein macOS Docker?**
- Apple Lizenz verbietet macOS in Containern
- Code-Signing benötigt echten Mac
- System-Webview (Tauri) benötigt macOS

## 🎨 Änderungen testen

### Schnelltest (ohne Build)
```bash
# Im Browser öffnen
open keyboard-tester.html
```

### Volltest (mit Build)
```bash
# Build erstellen
cd keyboard-tester-electron
./build-docker-linux.sh

# Executable testen
./releases/linux/Keyboard\ Tester-*.AppImage
```

## 📦 Distribution

Die fertigen Executables in `releases/` können direkt verteilt werden:

```
releases/
├── windows/Keyboard Tester 1.0.0.exe     (66 MB, portable)
├── linux/Keyboard Tester-*.AppImage      (99 MB, portable)
└── macos/Keyboard Tester.app             (5-89 MB, je nach Build)
```

Alle sind **portable** (keine Installation nötig)!

## ✅ Vorteile dieser Struktur

1. **Eine Source**: Änderungen nur an einer Stelle
2. **Automatische Kopien**: Build-Skripte übernehmen alles
3. **Sauberes Git**: Nur wichtige Dateien werden versioniert
4. **Release-Ordner**: Fertige Apps an einem Ort
5. **Reproduzierbar**: Docker-Builds sind identisch

## ⚠️ Häufige Fehler

**❌ FALSCH**: `keyboard-tester-electron/index.html` editieren
- Diese Datei wird bei jedem Build überschrieben!

**✅ RICHTIG**: `keyboard-tester.html` (im Hauptverzeichnis) editieren
- Build-Skript kopiert sie automatisch

## 🔍 Debugging

### Build schlägt fehl?

```bash
# Docker läuft?
docker ps

# Neueste HTML kopiert?
diff keyboard-tester.html keyboard-tester-electron/index.html

# Build-Artefakte löschen
cd keyboard-tester-electron
rm -rf dist/ node_modules/
```

### Alte Version gebaut?

Das Build-Skript kopiert **immer** die neueste Version vor dem Build.
Falls nicht, prüfen Sie:

```bash
# Ist keyboard-tester.html die neueste?
ls -lh keyboard-tester.html

# Build-Skript ausführbar?
ls -l keyboard-tester-electron/build-*.sh
```

## 📖 Weitere Dokumentation

- `README.md` - Haupt-Übersicht
- `keyboard-tester-electron/README-DOCKER.md` - Electron Docker-Builds
- `keyboard-tester-tauri/README-DOCKER.md` - Tauri Docker-Builds
- `BUILD-SUMMARY.md` - Build-Status
- `.gitignore` - Git-Konfiguration
