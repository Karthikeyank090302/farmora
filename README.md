# 🌿 Farmora — Agriculture E-Commerce Flutter App

> Farm Fresh, Delivered Fast | Performance-First Flutter UI with Krishi AI Chatbot

---

## 🚀 Quick Start

```bash
# 1. Install dependencies
flutter pub get

# 2. Add your API key (see Security Setup below)
# Edit .env and replace the placeholder

# 3. Run the app
flutter run
```

---

## 🔐 Security Setup (Anthropic API Key)

**Step 1 — Get your key**
- Go to [console.anthropic.com](https://console.anthropic.com)
- Navigate to **API Keys** → **Create Key**
- Copy the key (starts with `sk-ant-api03-...`)

**Step 2 — Configure `.env`**

Open `.env` in the project root and replace the placeholder:
```
ANTHROPIC_API_KEY=sk-ant-api03-your-real-key-here
```

**Step 3 — Verify `.gitignore`**

The `.gitignore` already includes `.env`. Confirm before pushing:
```bash
git status        # .env must NOT appear here
git rm --cached .env   # run this if .env is accidentally tracked
```

> ⚠️ Never hardcode the key in `.dart` files — APKs can be decompiled.

### Security Architecture

```
Flutter App  →  .env file (local only, gitignored)
                    ↓
              dotenv.env['ANTHROPIC_API_KEY']
                    ↓
              Anthropic API (claude-sonnet-4-20250514)
```

**For production release**, proxy through your own backend instead:
```
Flutter  →  Your Spring Boot Backend  →  Anthropic API
```
This way the key never leaves your server.

---

## 🏗️ Project Structure

```
farmora/
├── .env                          ← API key (gitignored, never commit)
├── .gitignore                    ← Includes .env, build/, keys
├── pubspec.yaml                  ← Dependencies incl. flutter_dotenv
│
└── lib/
    ├── main.dart                 ← Entry: loads .env before runApp()
    │
    ├── core/
    │   ├── constants/
    │   │   └── app_constants.dart      # Strings, durations, URLs
    │   ├── providers/
    │   │   └── app_providers.dart      # Riverpod: theme, nav, search, products
    │   ├── shell/
    │   │   └── app_shell.dart          # IndexedStack bottom nav
    │   ├── theme/
    │   │   └── app_theme.dart          # Full design system (light + dark)
    │   └── utils/
    │       ├── app_router.dart         # Named routes + transitions
    │       └── mock_data.dart          # 20 products, 4 banners, 10 categories
    │
    ├── features/
    │   ├── auth/screens/
    │   │   └── login_screen.dart       # Phone + OTP login
    │   ├── cart/
    │   │   ├── models/cart_item_model.dart
    │   │   ├── providers/cart_provider.dart   # StateNotifier (add/remove/qty)
    │   │   └── screens/cart_screen.dart
    │   ├── chatbot/
    │   │   ├── models/chat_message_model.dart
    │   │   ├── providers/chatbot_provider.dart  # dotenv + Anthropic API
    │   │   ├── screens/chatbot_screen.dart
    │   │   └── widgets/
    │   │       ├── chat_bubble.dart            # Bold markdown renderer
    │   │       └── typing_indicator.dart       # 3-dot bounce animation
    │   ├── home/
    │   │   ├── models/{banner,category}_model.dart
    │   │   ├── screens/home_screen.dart        # Sliver + lazy grid
    │   │   └── widgets/{home_banner,category_chip}.dart
    │   ├── product/
    │   │   ├── models/product_model.dart
    │   │   └── screens/
    │   │       ├── product_detail_screen.dart  # PageView + sticky CTA
    │   │       └── product_listing_screen.dart # Filter sheet + sort
    │   └── profile/
    │       ├── models/order_model.dart
    │       └── screens/profile_screen.dart
    │
    └── widgets/
        ├── product_card.dart           # Wishlist + add-to-cart card
        └── shimmer_widgets.dart        # Skeleton loaders
```

---

## 🎨 Design System

| Token | Value | Usage |
|-------|-------|-------|
| Primary | `#2E7D32` | CTAs, icons, highlights |
| Accent | `#FF6F00` | Discount badges, offer CTAs |
| Background | `#F9F6F1` | Warm beige page background |
| Display font | Playfair Display | Headings (editorial feel) |
| Body font | Nunito | UI text (friendly, readable) |
| Corner radius | 12px (md) | Cards, inputs, buttons |
| Grid spacing | 8pt base | xs=4 sm=8 md=16 lg=24 |

---

## ⚡ Performance Techniques

| Technique | Where Applied |
|-----------|--------------|
| `const` constructors | All `StatelessWidget`s |
| `IndexedStack` | Bottom nav (no re-renders on tab switch) |
| `SliverGrid.builder` | Product grids (lazy, only renders visible) |
| `ListView.builder` | Cart, orders, categories |
| `CachedNetworkImage` | All product images with shimmer placeholder |
| `.select()` on providers | Cart badge count, wishlist state |
| `FutureProvider` + mock delay | API-ready async pattern with shimmer |
| Flat widget trees | Minimal nesting throughout |

---

## 📱 Screens at a Glance

| Screen | Highlights |
|--------|-----------|
| **Home** | Banner PageView, category scroll, featured grid, stats strip |
| **Products** | Search + filter sheet, sort options, empty state |
| **Product Detail** | 3-image slider, nutrition info, quantity stepper, sticky CTA |
| **Cart** | Stepper, free delivery threshold, price breakdown, checkout |
| **Profile** | Gradient header, order history, dark mode toggle |
| **Login** | Phone + OTP, animated loading |
| **Krishi AI** | Live AI chatbot, typing indicator, quick replies, bold markdown |

---

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_riverpod` | Lightweight state management |
| `flutter_dotenv` | ✅ Secure API key loading from `.env` |
| `cached_network_image` | Image caching with shimmer |
| `shimmer` | Skeleton loading animations |
| `smooth_page_indicator` | Banner/image dots |
| `google_fonts` | Playfair Display + Nunito |
| `http` | Chatbot + future backend calls |
| `shared_preferences` | Theme persistence |
| `flutter_svg` | SVG icon support |

---

## 🔌 Backend Integration

The repository pattern is ready for Spring Boot. Replace the mock delay in providers:

```dart
// Before (mock):
final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  await Future.delayed(AppConstants.mockDelay);
  return MockData.products;
});

// After (real API):
final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final response = await http.get(
    Uri.parse('${AppConstants.baseUrl}/products'),
    headers: {'Authorization': 'Bearer $token'},
  );
  return (jsonDecode(response.body) as List)
      .map((j) => ProductModel.fromJson(j))
      .toList();
});
```

---

## 🌙 Dark Mode

Toggle in **Profile → Settings → Dark Mode**.
State persists via `SharedPreferences` across restarts.

---

*Built with 💚 for Indian farmers and consumers*
