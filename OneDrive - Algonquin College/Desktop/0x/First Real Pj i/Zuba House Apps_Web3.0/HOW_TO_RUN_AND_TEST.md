# 🚀 How to Run and Test the Complete App

## 📋 Quick Start (3 Steps)

### Step 1: Start Backend Server

**Open Terminal 1:**

```bash
cd "From Web/zuba-web2.0/server"
npm start
```

**Wait for:**
```
✅ MongoDB connected (PRIMARY)
✅ Server is running on port 8000
✅ Database: Connected
```

**If database not connected:**
- Follow `UPDATE_CONNECTION_STRING.md` to fix connection string
- Or continue anyway (server will run, but some features won't work)

---

### Step 2: Configure Mobile App API URL

**File:** `zuba_app/lib/core/constants/app_config.dart`

**For Android Emulator:**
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
   # Windows
   ipconfig | findstr IPv4
   
   # Mac/Linux
   ifconfig | grep inet
   ```
2. Update:
   ```dart
   static const String API_BASE_URL = 'http://192.168.1.XXX:8000';
   ```
   (Replace XXX with your actual IP)

---

### Step 3: Run Mobile App

**Open Terminal 2:**

```bash
cd zuba_app
flutter run
```

**Or choose device:**
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

---

## 🧪 Testing the App

### Test 1: Backend Health Check

**In Terminal (new window):**
```bash
curl http://localhost:8000/api/health
```

**Expected Response:**
```json
{
  "status": "healthy",
  "database": "Connected",
  "uptime": 123.45,
  "timestamp": "2024-..."
}
```

---

### Test 2: Mobile App Connection

1. **Open app** (should show login screen)
2. **Check connection status:**
   - If backend connected: Green checkmark ✅
   - If not: Red X ❌

3. **Pull down to refresh** (if connection failed)

---

### Test 3: User Registration

1. **Tap "Don't have an account? Register"**
2. **Fill form:**
   - Name: `Test User`
   - Email: `test@example.com`
   - Password: `password123`
   - Confirm Password: `password123`
3. **Tap "Register"**
4. **Check email for OTP code**
5. **Enter OTP** in verification screen
6. **Should redirect to login**

---

### Test 4: User Login

1. **Enter email:** `test@example.com`
2. **Enter password:** `password123`
3. **Tap "Login"**
4. **Should see home screen with products**

---

### Test 5: Browse Products

1. **Home screen shows:**
   - Featured products carousel (top)
   - All products grid (below)
2. **Tap any product**
3. **See product details:**
   - Product image
   - Name, price
   - Description
   - Quantity selector

---

### Test 6: Shopping Cart

1. **From product detail screen:**
   - Adjust quantity (if needed)
   - Tap "Add to Cart"
   - See success message

2. **View cart:**
   - Tap cart icon in app bar OR
   - Tap "Cart" in bottom navigation
   - See items, quantities, total

3. **Update cart:**
   - Increase/decrease quantities
   - Remove items
   - See total update

---

### Test 7: User Profile

1. **Tap "Profile"** in bottom navigation
2. **See user information:**
   - Name, email
   - Email verification status
   - Role, status

3. **Test logout:**
   - Tap "Logout"
   - Confirm
   - Should return to login screen

---

## 🎯 Complete Test Flow

### Full User Journey (5 minutes)

1. ✅ **Backend running** → `npm start` in server folder
2. ✅ **Mobile app running** → `flutter run` in zuba_app folder
3. ✅ **Register new user** → Fill form, verify email
4. ✅ **Login** → Use credentials
5. ✅ **Browse products** → See product list
6. ✅ **View product details** → Tap product
7. ✅ **Add to cart** → Add product
8. ✅ **View cart** → See items and total
9. ✅ **Update cart** → Change quantities
10. ✅ **View profile** → See user info
11. ✅ **Logout** → Return to login

---

## 🐛 Troubleshooting

### Problem: "Cannot connect to backend"

**Check:**
1. Backend is running: `curl http://localhost:8000/api/health`
2. API URL in `app_config.dart` is correct
3. For Android: Must use `10.0.2.2:8000` not `localhost`
4. For physical device: Use your computer's IP

**Fix:**
```dart
// Android Emulator
static const String API_BASE_URL = 'http://10.0.2.2:8000';

// Physical Device
static const String API_BASE_URL = 'http://192.168.1.100:8000';
```

### Problem: "Registration fails"

**Check:**
1. Backend database is connected
2. Email service is working (or skip email verification)
3. Check backend logs for errors

**Fix:**
- If database not connected: Fix connection string
- If email fails: Check SMTP settings (or modify backend to skip email for testing)

### Problem: "Products not loading"

**Check:**
1. Database has products
2. Backend API endpoint works: `curl http://localhost:8000/api/product/getAllProducts`
3. Check Flutter console for errors

**Fix:**
- Verify database connection
- Check backend logs
- Verify API endpoint in `api_endpoints.dart`

### Problem: "Login fails"

**Check:**
1. User exists in database
2. Email is verified (check OTP)
3. Password is correct
4. Backend logs show errors

**Fix:**
- Verify user in database
- Check email verification status
- Reset password if needed

---

## 📱 Running on Different Platforms

### Android Emulator

1. **Start Android Studio**
2. **Tools → Device Manager**
3. **Start an emulator**
4. **Run:**
   ```bash
   cd zuba_app
   flutter run
   ```
5. **API URL:** `http://10.0.2.2:8000`

### iOS Simulator (Mac Only)

1. **Start Simulator:**
   ```bash
   open -a Simulator
   ```
2. **Run:**
   ```bash
   cd zuba_app
   flutter run
   ```
3. **API URL:** `http://localhost:8000`

### Physical Android Device

1. **Enable USB Debugging:**
   - Settings → About Phone → Tap "Build Number" 7 times
   - Settings → Developer Options → Enable USB Debugging

2. **Connect via USB**

3. **Run:**
   ```bash
   cd zuba_app
   flutter run
   ```

4. **API URL:** `http://YOUR_COMPUTER_IP:8000`
   - Find IP: `ipconfig | findstr IPv4` (Windows)
   - Update `app_config.dart`

### Physical iOS Device (Mac Only)

1. **Trust computer** on device
2. **Connect via USB**
3. **Run:**
   ```bash
   cd zuba_app
   flutter run
   ```
4. **API URL:** `http://YOUR_COMPUTER_IP:8000`

### Chrome (Web)

1. **Run:**
   ```bash
   cd zuba_app
   flutter run -d chrome
   ```
2. **API URL:** `http://localhost:8000`

---

## 🎯 Quick Test Commands

```bash
# Test backend health
curl http://localhost:8000/api/health

# Test products endpoint
curl http://localhost:8000/api/product/getAllProducts

# Test MongoDB connection
cd "From Web/zuba-web2.0/server"
node test-mongodb-connection.js

# List Flutter devices
cd zuba_app
flutter devices

# Run on specific device
flutter run -d <device-id>

# Check Flutter setup
flutter doctor
```

---

## ✅ Success Indicators

**Backend:**
- ✅ Server running on port 8000
- ✅ Database connected
- ✅ Health check returns "healthy"

**Mobile App:**
- ✅ App opens without errors
- ✅ Connection status shows green ✅
- ✅ Can register users
- ✅ Can login
- ✅ Products load
- ✅ Cart works
- ✅ Profile shows user info

---

## 🎤 Presentation Test Flow

**Before presentation, test:**

1. **Backend:**
   ```bash
   curl http://localhost:8000/api/health
   ```
   Should return: `{"status":"healthy","database":"Connected"}`

2. **Mobile App:**
   - Open app
   - Register → Verify → Login
   - Browse products
   - Add to cart
   - View profile

3. **Both working together:**
   - App connects to backend ✅
   - Data loads from database ✅
   - All features functional ✅

---

## 📚 Related Guides

- `UPDATE_CONNECTION_STRING.md` - Fix database connection
- `zuba_app/STEP_BY_STEP_GUIDE.md` - Mobile app setup
- `From Web/zuba-web2.0/server/QUICK_SETUP_GUIDE.md` - Backend setup

---

**You're ready to test! Follow the steps above and everything should work! 🚀**

