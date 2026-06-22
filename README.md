# 💬 Random Quote Generator

A random quote app that fetches fresh quotes from the internet — built as part of my **App Development Internship at [CodeAlpha](https://www.codealpha.tech)** (Task 2).

Tap "New Quote", get a new quote. Simple as that — but done with care.

## ✨ Features

- 🌐 Fetches live, real quotes from the [dummyJSON API](https://dummyjson.com/quotes/random) — different every time
- 🎞️ Smooth fade + slide transition between quotes so the screen never feels like it jumps
- 📋 "Copy Quote" button — copies the quote and author to your clipboard instantly
- 🌗 Light, dark, and system theme modes — preference is saved and remembered
- 🎬 Animated splash screen on launch
- 📴 Graceful offline fallback — shows a quote even if there's no internet connection

## 🛠️ Built With

- [Flutter](https://flutter.dev) & Dart
- [`http`](https://pub.dev/packages/http) for API calls
- [`shared_preferences`](https://pub.dev/packages/shared_preferences) for theme persistence
- [dummyJSON API](https://dummyjson.com/quotes) — free, no key required

## 📂 Project Structure

```
lib/
├── main.dart
├── models/
│   └── quote.dart                # Quote data model + ZenQuotes JSON parser
├── services/
│   └── quote_service.dart        # Fetches quotes from the API
├── theme/
│   ├── app_theme.dart            # Light & dark ThemeData
│   └── theme_controller.dart     # Persisted theme mode
└── screens/
    ├── splash_screen.dart        # Animated launch screen
    └── home_screen.dart          # Main quote display screen
```

## 🚀 Getting Started

```bash
git clone https://github.com/Abdurrahman-Sudais/CodeAlpha_RandomQuoteGenerator.git
cd CodeAlpha_RandomQuoteGenerator
flutter pub get
flutter run
```

> **Note:** The app needs internet access to fetch quotes. Make sure your emulator or device has a connection. If it doesn't, it falls back to a built-in quote automatically.

## 🧠 What I Learned

- Making HTTP requests in Flutter with the `http` package and handling timeouts and errors properly
- Using `AnimatedSwitcher` with custom transition builders for smooth UI updates
- Designing a consistent, mood-appropriate color scheme with Material 3's `colorSchemeSeed`
- Keeping UI state (loading, success, error) clean and predictable with a simple state pattern

## 🙌 Acknowledgements

Thanks to [CodeAlpha](https://www.codealpha.tech) for the project brief, and [Dummy JSON](https://dummyjson.com/quotes) for the free quotes API.

---

**Author:** Abdurrahman Sudais  
📎 [LinkedIn](linkedin.com/in/call-him-sudais) · [GitHub](https://github.com/Abdurrahman-Sudais)
