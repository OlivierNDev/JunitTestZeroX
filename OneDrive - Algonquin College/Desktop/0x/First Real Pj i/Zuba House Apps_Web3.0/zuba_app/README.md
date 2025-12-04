# 🏠 Zuba House App v2.0

A beautiful, modern e-commerce mobile application built with Flutter, sharing the same MongoDB backend as the web platform.

![Flutter](https://img.shields.io/badge/Flutter-3.9.2+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.2+-0175C2?logo=dart)
![MongoDB](https://img.shields.io/badge/MongoDB-Backend-47A248?logo=mongodb)

## ✨ Features

### Core Features
- ✅ **Beautiful UI** - Modern, animated interface with custom theme
- ✅ **Authentication** - Email/password, OTP verification
- ✅ **Product Browsing** - Grid views, featured products, categories
- ✅ **Product Details** - Image gallery, pricing, stock status
- ✅ **Search** - Real-time product search
- ✅ **Categories** - Browse by category
- ✅ **Wishlist** - Offline support, persists between sessions
- ✅ **Shopping Cart** - Add/remove, quantity management
- ✅ **Checkout** - Multi-step checkout flow
- ✅ **Orders** - Order history, tracking, cancellation
- ✅ **User Profile** - Account management

### Technical Features
- ✅ **State Management** - Provider pattern
- ✅ **API Integration** - Dio with interceptors
- ✅ **Token Refresh** - Automatic JWT refresh
- ✅ **Error Handling** - Graceful error states
- ✅ **Loading States** - Shimmer animations
- ✅ **Pull to Refresh** - Refresh data
- ✅ **Infinite Scroll** - Pagination support

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.9.2+
- Dart SDK 3.9.2+
- Android Studio / VS Code
- Node.js 18+ (for backend)

### 1. Start the Backend Server

```powershell
cd "Web/zuba-web2.0/server"
npm install
npm run dev
```

The server will start on `http://localhost:5000`

### 2. Configure the App

Update `lib/core/constants/app_config.dart`:

```dart
// For Android Emulator
static const String API_BASE_URL = 'http://10.0.2.2:5000';

// For iOS Simulator
static const String API_BASE_URL = 'http://localhost:5000';

// For Physical Device
static const String API_BASE_URL = 'http://YOUR_IP:5000';
```

### 3. Run the App

```powershell
cd zuba_app
flutter pub get
flutter run
```

## 📁 Project Structure

```
zuba_app/
├── lib/
│   ├── core/
│   │   ├── api/
│   │   │   ├── api_client.dart          # HTTP client with auth
│   │   │   └── api_endpoints.dart       # API endpoints
│   │   ├── constants/
│   │   │   └── app_config.dart          # App configuration
│   │   ├── theme/
│   │   │   ├── app_colors.dart          # Color palette
│   │   │   ├── app_typography.dart      # Text styles
│   │   │   └── app_theme.dart           # Theme config
│   │   └── widgets/
│   │       ├── custom_button.dart       # Button variants
│   │       ├── custom_text_field.dart   # Input fields
│   │       ├── product_card.dart        # Product cards
│   │       ├── category_card.dart       # Category cards
│   │       ├── shimmer_loading.dart     # Loading skeletons
│   │       └── empty_state.dart         # Empty states
│   ├── models/
│   │   ├── product_model.dart
│   │   ├── category_model.dart
│   │   ├── cart_model.dart
│   │   ├── order_model.dart
│   │   └── user_model.dart
│   ├── providers/
│   │   ├── auth_provider.dart           # Auth state
│   │   ├── product_provider.dart        # Products state
│   │   ├── cart_provider.dart           # Cart state
│   │   ├── wishlist_provider.dart       # Wishlist state
│   │   └── order_provider.dart          # Orders state
│   ├── services/
│   │   ├── auth_service.dart            # Auth API
│   │   ├── product_service.dart         # Products API
│   │   ├── category_service.dart        # Categories API
│   │   ├── cart_service.dart            # Cart API
│   │   └── order_service.dart           # Orders API
│   ├── screens/
│   │   ├── splash_screen.dart           # Animated splash
│   │   ├── onboarding_screen.dart       # Onboarding flow
│   │   ├── main_screen.dart             # Bottom nav shell
│   │   ├── home/
│   │   │   └── home_screen.dart         # Home with products
│   │   ├── categories/
│   │   │   └── categories_screen.dart   # Category grid
│   │   ├── cart/
│   │   │   └── cart_screen.dart         # Shopping cart
│   │   ├── wishlist/
│   │   │   └── wishlist_screen.dart     # Saved items
│   │   ├── profile/
│   │   │   └── profile_screen.dart      # User profile
│   │   ├── product/
│   │   │   └── product_detail_screen.dart
│   │   ├── search/
│   │   │   └── search_screen.dart       # Search products
│   │   ├── checkout/
│   │   │   ├── checkout_screen.dart     # Checkout flow
│   │   │   └── order_success_screen.dart
│   │   ├── orders/
│   │   │   ├── orders_screen.dart       # Order history
│   │   │   └── order_detail_screen.dart
│   │   └── auth/
│   │       ├── login_screen.dart
│   │       ├── register_screen.dart
│   │       └── otp_verification_screen.dart
│   └── main.dart
├── assets/
│   ├── images/
│   ├── icons/
│   ├── fonts/
│   └── animations/
└── pubspec.yaml
```

## 🎨 Theme System

### Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Primary | `#E85D3B` | Main actions, highlights |
| Secondary | `#FFC107` | Accents, warnings |
| Accent | `#00897B` | Success, teal elements |
| Background | `#F8F9FA` | Page backgrounds |
| Surface | `#FFFFFF` | Cards, sheets |

### Typography

Using system fonts with custom styling:
- Display: Bold headlines
- Title: Section headers
- Body: Regular text
- Label: Buttons, chips

## 🔧 API Integration

### Shared Backend

The app connects to the same MongoDB + Express backend as the web:

```
┌────────────────────────────────────────┐
│     MongoDB + Express Backend          │
│     (zuba-web2.0/server)               │
│     Port: 5000                         │
└──────────────┬─────────────────────────┘
               │
    ┌──────────┼──────────┐
    │          │          │
    ▼          ▼          ▼
  Flutter    React      React
   App      Client     Admin
```

### Key Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/user/register` | POST | Registration |
| `/api/user/login` | POST | Login |
| `/api/product/getAllProducts` | GET | List products |
| `/api/category` | GET | List categories |
| `/api/cart/add` | POST | Add to cart |
| `/api/order/create` | POST | Create order |

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `dio` | HTTP client |
| `cached_network_image` | Image caching |
| `flutter_animate` | Animations |
| `iconsax` | Icons |
| `shimmer` | Loading effects |
| `intl` | Date formatting |
| `carousel_slider` | Image carousels |

## 🚢 Build & Deploy

### Android

```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

## 🔐 Admin Panel

The web admin panel (`zuba-web2.0/admin`) is shared:
- Same MongoDB database
- Same product catalog
- Same order management
- Same user accounts

## 📞 Support

For issues or questions, contact the Zuba House development team.

---

Made with ❤️ by Zuba House
