# 🔧 Fix Android Studio Error

## ❌ Error You're Seeing

```
cccsscd : The term 'cccsscd' is not recognized...
```

## ✅ Solution: This is a Typo!

`cccsscd` is not a real command - it looks like you accidentally typed something.

---

## 🚀 Correct Way to Run Flutter App

### Option 1: Using Android Studio

1. **Open Android Studio**
2. **File → Open**
3. **Navigate to:** `zuba_app` folder
4. **Wait for:** Project to load and sync
5. **Click:** Green "Run" button (▶️) at top
6. **Select:** Your device/emulator
7. **Click:** OK

### Option 2: Using Terminal (Recommended)

**Open Terminal/PowerShell:**

```bash
cd zuba_app
flutter run
```

**Or specify device:**
```bash
# List devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

---

## 🎯 Step-by-Step: Run Mobile App

### Step 1: Open Terminal

**Windows:**
- Press `Win + X`
- Choose "Terminal" or "PowerShell"

### Step 2: Navigate to App

```bash
cd "C:\Users\ZeroX\OneDrive - Algonquin College\Desktop\0x\First Real Pj i\Zuba House Apps_Web3.0\zuba_app"
```

**Or shorter:**
```bash
cd zuba_app
```

### Step 3: Check Flutter Setup

```bash
flutter doctor
```

**Should show:**
- ✅ Flutter
- ✅ Android toolchain
- ✅ Connected device

### Step 4: Run App

```bash
flutter run
```

**Flutter will:**
- Build the app
- Install on device/emulator
- Launch the app

---

## 🐛 Common Errors & Fixes

### Error: "No devices found"

**Fix:**
1. **Start Android Emulator:**
   - Open Android Studio
   - Tools → Device Manager
   - Start an emulator

2. **Or connect physical device:**
   - Enable USB debugging
   - Connect via USB

### Error: "Flutter not found"

**Fix:**
```bash
# Check Flutter is installed
flutter --version

# If not found, add to PATH or reinstall Flutter
```

### Error: "Gradle build failed"

**Fix:**
```bash
cd zuba_app
flutter clean
flutter pub get
flutter run
```

### Error: "Port already in use"

**Fix:**
```bash
# Kill process using port
# Or restart Android Studio/emulator
```

---

## ✅ Correct Commands Reference

**Never use:** `cccsscd` ❌

**Use these instead:**

```bash
# Navigate to app
cd zuba_app

# Run app
flutter run

# Check devices
flutter devices

# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check Flutter setup
flutter doctor
```

---

## 🎯 Quick Start (Copy & Paste)

**Terminal 1 (Backend):**
```bash
cd "From Web/zuba-web2.0/server"
npm start
```

**Terminal 2 (Mobile App):**
```bash
cd zuba_app
flutter run
```

**Terminal 3 (Admin Panel - Optional):**
```bash
cd "From Web/zuba-web2.0/admin"
npm run dev
```

---

## 📱 Running in Android Studio

### Method 1: Open Project

1. **Android Studio → File → Open**
2. **Select:** `zuba_app` folder
3. **Wait:** For Gradle sync to complete
4. **Click:** Run button (▶️)
5. **Select:** Device/Emulator
6. **Click:** OK

### Method 2: Import Project

1. **Android Studio → File → New → Import Project**
2. **Browse to:** `zuba_app` folder
3. **Select:** `pubspec.yaml`
4. **Click:** OK
5. **Wait:** For setup
6. **Click:** Run button

---

## 🧪 Test Everything Works

### 1. Backend
```bash
curl http://localhost:8000/api/health
```
Should return: `{"status":"healthy",...}`

### 2. Mobile App
- Opens without errors
- Shows login screen
- Can connect to backend

### 3. Admin Panel
- Opens at http://localhost:5174
- Can login
- Dashboard loads

---

## ✅ Success Checklist

- [ ] Backend running: `npm start` in server folder
- [ ] Mobile app runs: `flutter run` in zuba_app folder
- [ ] No "cccsscd" errors (that was a typo)
- [ ] App opens on device/emulator
- [ ] Can see login screen
- [ ] Can connect to backend

---

**The error was just a typo! Use `cd zuba_app` then `flutter run` instead! 🚀**

