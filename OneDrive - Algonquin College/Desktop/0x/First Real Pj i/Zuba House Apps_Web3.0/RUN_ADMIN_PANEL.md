# 🖥️ How to Run Admin Panel

## ✅ Admin Panel is Already Built!

The admin panel is a **React web application** that connects to your backend API.

---

## 🚀 Quick Start (3 Steps)

### Step 1: Make Sure Backend is Running

**Terminal 1:**
```bash
cd "From Web/zuba-web2.0/server"
npm start
```

**Wait for:**
```
✅ Server is running on port 8000
```

---

### Step 2: Install Admin Panel Dependencies (First Time Only)

**Terminal 2:**
```bash
cd "From Web/zuba-web2.0/admin"
npm install
```

**This only needs to be done once!**

---

### Step 3: Run Admin Panel

**Same Terminal 2:**
```bash
npm run dev
```

**You'll see:**
```
  VITE v6.x.x  ready in xxx ms

  ➜  Local:   http://localhost:5174/
  ➜  Network: use --host to expose
```

**Open in browser:**
👉 **http://localhost:5174**

---

## 🎯 Access Admin Panel

1. **Open browser**
2. **Go to:** `http://localhost:5174`
3. **Login** with admin credentials
4. **Manage:**
   - Products
   - Orders
   - Users
   - Reviews
   - Categories
   - Dashboard

---

## 🔧 Configuration

The admin panel automatically connects to:
- **Backend:** `http://localhost:8000` (or your backend URL)
- **Same database** as mobile app
- **Same API** as mobile app

**No configuration needed!** It uses the same backend.

---

## 🐛 Troubleshooting

### "Cannot connect to backend"

**Check:**
1. Backend is running: `curl http://localhost:8000/api/health`
2. Backend is on port 8000 (not 5000)
3. CORS is configured (should be automatic)

**Fix:**
- Make sure backend is running first
- Check backend terminal for errors

### "npm install fails"

**Fix:**
```bash
# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### "Port 5174 already in use"

**Fix:**
```bash
# Use different port
npm run dev -- --port 5175
```

---

## 📋 Complete Setup (All 3 Apps)

### Terminal 1: Backend
```bash
cd "From Web/zuba-web2.0/server"
npm start
```

### Terminal 2: Admin Panel
```bash
cd "From Web/zuba-web2.0/admin"
npm install  # First time only
npm run dev
```
**Access:** http://localhost:5174

### Terminal 3: Mobile App
```bash
cd zuba_app
flutter run
```

---

## ✅ Success Indicators

**Admin Panel:**
- ✅ Opens at http://localhost:5174
- ✅ Shows login page
- ✅ Can login with admin credentials
- ✅ Dashboard loads
- ✅ Can manage products/orders/users

**All Connected:**
- ✅ Admin panel → Backend API
- ✅ Mobile app → Backend API
- ✅ Both use same database
- ✅ Changes in admin reflect in mobile app

---

## 🎯 Admin Panel Features

- **Dashboard:** Statistics and overview
- **Products:** Add, edit, delete products
- **Orders:** View and manage orders
- **Users:** Manage user accounts
- **Reviews:** Approve/reject reviews
- **Categories:** Manage categories
- **Settings:** App configuration

---

## 📚 Related

- Backend: `From Web/zuba-web2.0/server`
- Mobile App: `zuba_app`
- All use same backend API!

---

**Admin panel is ready! Just run `npm run dev` in the admin folder! 🚀**
