# 🚀 Run the App - Quick Guide

## ⚡ 3 Simple Steps

### Step 1: Start Backend (Terminal 1)

```bash
cd "From Web/zuba-web2.0/server"
npm start
```

**✅ Wait for this:**
```
✅ MongoDB connected (PRIMARY)
✅ Server is running on port 8000
✅ Database: Connected
```

**Keep this terminal open!**

---

### Step 2: Update Mobile App API URL (One Time)

**File:** `zuba_app/lib/core/constants/app_config.dart`

**For Android Emulator (Default):**
```dart
static const String API_BASE_URL = 'http://10.0.2.2:8000';
```

**For iOS Simulator (Mac):**
```dart
static const String API_BASE_URL = 'http://localhost:8000';
```

**For Physical Device:**
1. Find your computer's IP:
   ```bash
   ipconfig | findstr IPv4  # Windows
   ```
   Example: `192.168.1.100`

2. Update:
   ```dart
   static const String API_BASE_URL = 'http://192.168.1.100:8000';
   ```

---

### Step 3: Run Mobile App (Terminal 2)

```bash
cd zuba_app
flutter run
```

**Or choose device:**
```bash
# See available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

---

## 🧪 Test the App

### 1. Check Connection
- App opens → Should show green ✅ if backend connected
- If red ❌ → Pull down to refresh

### 2. Register User
- Tap "Register"
- Fill: Name, Email, Password
- Submit → Check email for OTP
- Enter OTP → Verify

### 3. Login
- Enter email & password
- Tap "Login"
- Should see home screen with products

### 4. Browse Products
- Scroll through products
- Tap any product → See details

### 5. Add to Cart
- Tap "Add to Cart"
- Tap cart icon → See items

### 6. View Profile
- Tap "Profile" in bottom nav
- See user info
- Tap "Logout" to sign out

---

## 🎯 What You'll See

### Backend Terminal:
```
✅ Server is running on port 8000
✅ Database: Connected
🚀 REQUEST[GET] => /api/product/getAllProducts
✅ RESPONSE[200] => /api/product/getAllProducts
```

### Mobile App:
- Login screen (first time)
- Home screen with products (after login)
- Product details when tapping
- Cart with items
- Profile with user info

---

## 🐛 Quick Fixes

### "Cannot connect to backend"

**Check:**
1. Backend is running? → `curl http://localhost:8000/api/health`
2. API URL correct? → Check `app_config.dart`
3. Android emulator? → Must use `10.0.2.2:8000`

### "Products not loading"

**Check:**
1. Database connected? → Backend should show "✅ Database: Connected"
2. Backend has products? → Check database
3. Network connection? → Check internet

### "Registration fails"

**Check:**
1. Database connected
2. Email service working (or skip for testing)
3. Backend logs for errors

---

## ✅ Success Checklist

- [ ] Backend running on port 8000
- [ ] Database connected (or at least server running)
- [ ] Mobile app API URL configured
- [ ] Mobile app runs without errors
- [ ] Can see login screen
- [ ] Can register user
- [ ] Can login
- [ ] Products load
- [ ] Cart works

---

## 🎤 For Presentation

**Before starting:**
1. ✅ Backend running
2. ✅ Database connected (if possible)
3. ✅ Mobile app configured
4. ✅ Test account ready (optional)

**During demo:**
1. Show backend terminal (server running)
2. Show mobile app
3. Register → Login → Browse → Cart → Profile

---

**That's it! Follow these 3 steps and you're running! 🚀**

See `HOW_TO_RUN_AND_TEST.md` for detailed testing guide.

