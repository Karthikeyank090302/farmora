# ⚡ Farmora — Quick Setup Guide

## Prerequisites
- Flutter SDK ≥ 3.0.0 → [flutter.dev/install](https://flutter.dev/install)
- Android Studio or VS Code with Flutter extension
- An Android/iOS device or emulator

---

## Step 1 — Install dependencies
```bash
flutter pub get
```

## Step 2 — Add your Anthropic API key
Open the `.env` file in the project root:
```
ANTHROPIC_API_KEY=sk-ant-api03-YOUR_KEY_HERE
```
Get a key free at → **console.anthropic.com**

## Step 3 — Run the app
```bash
flutter run
```

## Step 4 — Build release APK
```bash
flutter build apk --release --split-per-abi
```
Find APK at: `build/app/outputs/flutter-apk/`

---

## Troubleshooting

**`flutter pub get` fails?**
→ Make sure Flutter SDK is in your PATH

**Chatbot shows "Setup required"?**
→ Your `.env` still has the placeholder. Replace it with your real key.

**Images not loading?**
→ Check internet connection. The app uses picsum.photos for mock images.

**Dark mode not saving?**
→ Run on a real device or emulator (not Flutter Web).

---

## Folder Quick Reference

| Folder | What's inside |
|--------|--------------|
| `lib/core/` | Theme, providers, router, mock data |
| `lib/features/` | One folder per screen/feature |
| `lib/widgets/` | Shared reusable widgets |
| `.env` | Your API key (never commit this!) |
