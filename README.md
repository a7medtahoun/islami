<div align="center">

**اللهم صلِّ على سيدنا محمد ﷺ**

# Islami 🕌

</div>

An Islamic mobile application built with **Flutter** as part of the **NTI** training program, under the supervision of **Eng. Youssef Hadwa**.

> 🎓 **Training project:** we are still in the training phase and building this app step by step alongside the course. So far, we have built the **Splash Screen**, the **Onboarding Screens**, the **Bottom Navigation Bar**, and the **Quran Screen**. More features will be added as we progress through the curriculum.

---

## 📸 Screenshots

### Splash Screen

<p align="center">
  <img src="screenshots/splash.png" width="220" alt="Splash Screen" />
</p>

### Onboarding Screens

| 1. Welcome | 2. Community | 3. Reading the Quran | 4. Praise | 5. Holy Quran Radio |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/onboarding_1.png" width="170" alt="Welcome" /> | <img src="screenshots/onboarding_2.png" width="170" alt="Community" /> | <img src="screenshots/onboarding_3.png" width="170" alt="Reading the Quran" /> | <img src="screenshots/onboarding_4.png" width="170" alt="Praise" /> | <img src="screenshots/onboarding_5.png" width="170" alt="Holy Quran Radio" /> |

### Quran Screen

<p align="center">
  <img src="screenshots/quranScreen.png" width="220" alt="Quran Screen" />
</p>

---

## ✅ Done So Far

- **Splash screen** using Flutter's native splash
- **5-page onboarding flow** using `PageView`
- Custom **page indicator** that reflects the current page
- **Back / Next / Finish** navigation controls
- **Bottom Navigation Bar** with custom SVG icons
- **Quran screen** with a sura name field, a Most Recently section, and a suras list (static data for now)
- Responsive sizing across different screen sizes
- Dark theme with a gold accent color palette

## 🗺️ Roadmap

The training is split into stages, and the app grows with each one:

**1. UI and Responsive Design**
- [x] Scrollable and responsive widgets
- [x] Bottom Navigation Bar
- [ ] Tab Bar

**2. Networking (REST APIs)**
- [ ] Quran Surah API
- [ ] Hadith API
- [ ] Azkar API

**3. State Management**
- [ ] Built-in state management
- [ ] Bloc / Cubit
- [ ] Provider

## 🛠️ Tech Stack

| Category | Tools |
| --- | --- |
| Framework | Flutter (Dart) |
| Navigation | [`go_router`](https://pub.dev/packages/go_router) |
| Responsiveness | [`flutter_screenutil`](https://pub.dev/packages/flutter_screenutil) |
| SVG Icons | [`flutter_svg`](https://pub.dev/packages/flutter_svg) |

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (with Dart 3.10+)
- Android Studio or VS Code with the Flutter extension
- An emulator or a physical device

### Run the project

```bash
# Clone the repository
git clone https://github.com/USERNAME/REPO_NAME.git

# Move into the project folder
cd REPO_NAME

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## 📁 Project Structure

The project is organized **feature-first**. Every new feature (screen) follows the same structure:

```
lib/
├── core/                          # Shared across the whole app
│   ├── app_colors.dart
│   ├── app_constants.dart
│   ├── app_text_style.dart
│   └── text_in_app.dart
└── features/
    ├── intro_screen/              # Feature: splash and onboarding
    │   ├── presentation/          # The screen itself
    │   │   └── intro_screen.dart
    │   └── widgets/               # Widgets used by this feature
    │       ├── first_screen_for_onboarding.dart
    │       ├── second_screen_for_onboarding.dart
    │       ├── ...
    │       └── indicator_custom_widget.dart
    └── <next_feature>/            # Every upcoming feature follows the same pattern
        ├── presentation/
        └── widgets/
```

| Folder | Purpose |
| --- | --- |
| `core/` | Colors, text styles, constants, and text shared by all features |
| `features/<feature>/presentation/` | The feature's screen(s) |
| `features/<feature>/widgets/` | Smaller widgets used by that feature's screens |

## 🎓 About the Training

This project is part of the **NTI (National Telecommunication Institute)** Flutter training, taught by **Eng. Youssef Hadwa**.