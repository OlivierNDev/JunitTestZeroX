# 🚀 Step-by-Step Guide to Run Zuba House Mobile App

## Prerequisites

✅ Flutter SDK installed (v3.9.2+)  
✅ Node.js installed (for backend)  
✅ Android Studio / Xcode (for emulators)  
✅ Backend server code available

---

## 📋 Step 1: Configure Backend URL

**Location:** `zuba_app/lib/core/constants/app_config.dart`

**For Android Emulator:**
```dart
static const String API_BASE_URL = 'http://10.0.2.2:5000';
```

**For iOS Simulator (Mac):**
```dart
static const String API_BASE_URL = 'http://localhost:5000';
```

**For Physical Device:**
1. Find your computer's IP: `ipconfig` (Windows) or `ifconfig` (Mac/Linux)
2. Update: `http://YOUR_IP:5000` (e.g., `http://192.168.1.100:5000`)
3. Update backend CORS to allow your IP

---

## 📋 Step 2: Start Backend Server

### Open Terminal 1 (Backend)

```bash
# Navigate to backend
cd "From Web/zuba-web2.0/server"

# Install dependencies (first time only)
npm install

# Start server
npm start
```

**Expected Output:**
```
✅ Server is running on port 5000
📍 Environment: development
```

**Verify Backend:**
- Open browser: `http://localhost:5000/api/health`
- Should see: `{"status":"healthy",...}`

---

## 📋 Step 3: Install Flutter Dependencies

### Open Terminal 2 (Flutter)

```bash
# Navigate to Flutter app
cd zuba_app

# Install dependencies
flutter pub get
```

**Expected Output:**
```
Resolving dependencies...
Got dependencies!
```

---

## 📋 Step 3: Check Flutter Setup

```bash
flutter doctor
```

**Should show:**
- ✅ Flutter
- ✅ Android toolchain (or iOS)
- ✅ Connected device

---

## 📋 Step 4: Run the App

### Option A: Android Emulator

1. **Start Android Emulator:**
   - Open Android Studio
   - Tools → Device Manager
   - Start an emulator

2. **Run App:**
   ```bash
   flutter run
   ```

### Option B: iOS Simulator (Mac Only)

1. **Start iOS Simulator:**
   ```bash
   open -a Simulator
   ```

2. **Run App:**
   ```bash
   flutter run
   ```

### Option C: Physical Device

1. **Android:**
   - Enable USB debugging
   - Connect via USB
   - Run: `flutter run`

2. **iOS:**
   - Trust computer on device
   - Connect via USB
   - Run: `flutter run`

### Option D: Chrome (Web)

```bash
flutter run -d chrome
```

---

## 📋 Step 5: Test the App

### 5.1 Register New User

1. App opens to **Login Screen**
2. Tap **"Don't have an account? Register"**
3. Fill in:
   - Full Name
   - Email
   - Password (min 6 characters)
   - Confirm Password
4. Tap **"Register"**
5. Check your email for **OTP code**

### 5.2 Verify Email

1. Enter **6-digit OTP** from email
2. Tap **"Verify"**
3. You'll be redirected to **Login Screen**

### 5.3 Login

1. Enter **email** and **password**
2. Tap **"Login"**
3. You'll see **Home Screen** with products

### 5.4 Browse Products

1. **Featured Products** carousel at top
2. **All Products** grid below
3. Tap any product to see **details**

### 5.5 Add to Cart

1. Open **Product Detail** screen
2. Adjust **quantity** (if needed)
3. Tap **"Add to Cart"**
4. See success message

### 5.6 View Cart

1. Tap **Cart icon** in app bar OR
2. Tap **Cart** in bottom navigation
3. See all items
4. Update quantities or remove items
5. See **total amount**

### 5.7 View Profile

1. Tap **Profile** in bottom navigation
2. See user information
3. Tap **Logout** to sign out

---

## 🐛 Troubleshooting

### Problem: "Cannot connect to backend"

**Solutions:**
1. ✅ Check backend is running (Terminal 1)
2. ✅ Verify backend URL in `app_config.dart`
3. ✅ For Android: Use `10.0.2.2` not `localhost`
4. ✅ Check backend CORS settings
5. ✅ Try: `curl http://localhost:5000/api/health`

### Problem: "Login failed"

**Solutions:**
1. ✅ Make sure email is verified (check OTP)
2. ✅ Check backend logs for errors
3. ✅ Verify email/password are correct
4. ✅ Check user status in database

### Problem: "No products showing"

**Solutions:**
1. ✅ Check backend has products in database
2. ✅ Verify API endpoint: `/api/product/getAllProducts`
3. ✅ Check network connection
4. ✅ Look at Flutter console for errors

### Problem: "App won't build"

**Solutions:**
1. ✅ Run: `flutter clean`
2. ✅ Run: `flutter pub get`
3. ✅ Check Flutter version: `flutter --version`
4. ✅ Update dependencies if needed

### Problem: "Backend CORS error"

**Solutions:**
1. ✅ Open: `From Web/zuba-web2.0/server/index.js`
2. ✅ Add mobile origins to CORS config
3. ✅ Or set `NODE_ENV=development` (allows all origins)

---

## 📱 App Features Checklist

- [x] User Registration
- [x] Email Verification (OTP)
- [x] User Login
- [x] Product Listing
- [x] Featured Products
- [x] Product Details
- [x] Add to Cart
- [x] View Cart
- [x] Update Cart Quantities
- [x] Remove from Cart
- [x] User Profile
- [x] Logout

---

## 🎯 Next Features to Add

- [ ] Checkout Process
- [ ] Order History
- [ ] Search Products
- [ ] Filter by Category
- [ ] User Address Management
- [ ] Payment Integration
- [ ] Push Notifications
- [ ] Wishlist

---

## 📞 Quick Commands Reference

```bash
# Start backend
cd "From Web/zuba-web2.0/server"
npm start

# Run Flutter app
cd zuba_app
flutter run

# Check Flutter setup
flutter doctor

# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check for errors
flutter analyze

# List connected devices
flutter devices
```

---

## ✅ Success Indicators

You'll know everything is working when:

1. ✅ Backend shows: `✅ Server is running on port 5000`
2. ✅ App opens without errors
3. ✅ Login screen appears
4. ✅ Can register new user
5. ✅ Receive OTP email
6. ✅ Can verify email
7. ✅ Can login
8. ✅ Products load on home screen
9. ✅ Can view product details
10. ✅ Can add to cart
11. ✅ Cart shows items
12. ✅ Profile shows user info

---

**🎉 You're all set! Happy coding!**

