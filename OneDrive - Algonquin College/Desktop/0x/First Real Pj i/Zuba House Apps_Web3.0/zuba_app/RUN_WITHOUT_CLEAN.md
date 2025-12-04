# 🚀 Run Flutter App Without Clean (Fix Build Lock Error)

## ❌ Problem

Files are locked by OneDrive or other processes, preventing build.

## ✅ Solution: Run Without Clean Step

### Method 1: Use Gradle Directly (Recommended)

```bash
cd zuba_app
cd android
.\gradlew assembleDebug --no-build-cache
```

Then install:
```bash
cd ..
flutter install
```

### Method 2: Skip Clean in Flutter

```bash
cd zuba_app
flutter run --no-pub
```

### Method 3: Build Release APK (Skips Debug Clean)

```bash
cd zuba_app
flutter build apk --release
```

Then install manually on device/emulator.

---

## 🔧 Permanent Fix

### Step 1: Close Everything

1. **Close Android Studio**
2. **Close all File Explorer windows** in project folder
3. **Pause OneDrive sync:**
   - Right-click OneDrive icon in system tray
   - Click "Pause syncing" → "2 hours"

### Step 2: Delete Build Folder Manually

1. **Open File Explorer**
2. **Navigate to:** `zuba_app\build`
3. **Right-click** → **Delete**
4. **If it says "File in use":**
   - Click "Skip" for locked files
   - Delete what you can

### Step 3: Run Again

```bash
cd zuba_app
flutter pub get
flutter run
```

---

## 🎯 Quick Fix Script

Run this PowerShell script:

```powershell
cd zuba_app
.\fix_build_lock.ps1
```

---

## 💡 Best Solution: Move Project Out of OneDrive

**OneDrive causes file locking issues. Move project to:**

```
C:\Projects\ZubaHouse\zuba_app
```

**Or:**

```
D:\Projects\zuba_app
```

Then:
```bash
cd C:\Projects\ZubaHouse\zuba_app
flutter clean
flutter pub get
flutter run
```

---

## ✅ Try This Now

```bash
# Navigate to project
cd "C:\Users\ZeroX\OneDrive - Algonquin College\Desktop\0x\First Real Pj i\Zuba House Apps_Web3.0\zuba_app"

# Build directly with Gradle (skips Flutter clean)
cd android
.\gradlew assembleDebug

# Go back and install
cd ..
flutter install
```

---

**This should work even with locked files! 🚀**

