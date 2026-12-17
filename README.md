# ⚽ Stadion Go
### Football stadium booking & sports gear store app (Demo)

Stadion Go is a responsive Flutter application concept for finding and booking football pitches, managing reservations with live payment countdowns, and shopping for football gear, all in one place.

> **⚠️ Demo version.** This project is a UI/UX demo. All stadiums, time slots, orders, store products, and notifications are **sample data** managed locally inside the app. No real-time backend API or payment gateway is connected yet.

## ✨ Features

- **Home discovery**: Auto-sliding promotional banner carousel with animated indicators, stadium search bar, location toggle, and stadium cards with hourly pricing and distance.
- **Stadium details**: Multi-image preview carousel, pitch specifications (format such as `11x11`, indoor/outdoor type, artificial/natural surface), favorite toggle, phone contact, and direct booking flow.
- **Time-slot booking**: Interactive 5-day date picker and hourly time-slot selection (`16:00 - 24:00`) with deposit/prepayment calculation and instant order creation.
- **Order management**: Filter bookings by status (**Active / Completed / Cancelled**), track a 10-minute payment countdown window, and select payment methods via interactive bottom sheets.
- **Sports store & cart**: Searchable product catalog with category filters (**All / Jerseys / Footwear / Balls**), product detail view (size and quantity selection), like counts, and a shopping cart with prepayment calculation.
- **Notifications & profile**: Dedicated notifications screen, editable user profile, language selection, and theme/notification preference toggles.
- **Animated bottom navigation bar**: A custom 4-tab navigation bar (`Asosiy`, `Buyurtma`, `Do‘kon`, `Profil`) with smooth transitions, haptic feedback, and `IndexedStack` state preservation.

## 🛠️ Tech Stack

| Technology | Purpose |
| --- | --- |
| Flutter | Cross-platform UI framework |
| Dart (SDK ^3.12.2) | Programming language |
| Material & Cupertino widgets | Core UI components |
| `provider` / `ChangeNotifier` / `ValueNotifier` | Lightweight state management |
| `google_fonts` | Typography (Inter) |
| `font_awesome_flutter` | Icons |
| `url_launcher` | External links & phone calls |
| `image_picker` | Media selection |
| `flutter_launcher_icons` | App icon generation |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (Dart 3.12.2 or newer)
- Chrome, an Android device/emulator, or an iOS simulator
- Android Studio or Visual Studio Code (recommended)

### Installation

```bash
git clone https://github.com/jaloliddinegamberdiyevvv/stadion-go-app.git
cd stadion-go-app
flutter pub get
flutter run -d chrome
```

To run on another device:

```bash
flutter devices
flutter run -d <device-id>
```

## 🗺️ Roadmap

- [ ] Connect a real backend API for live stadium availability, bookings, and store inventory
- [ ] Integrate real payment providers (Click, Payme, Uzum)
- [ ] Persist user profile, favorites, and cart items locally
- [ ] Full dark mode support across all screens
- [ ] Multi-language support (Uzbek, Russian, English)
- [ ] Push notifications for booking reminders and order updates
- [ ] Automated widget and unit tests

## 📂 Project Structure

```text
lib/
├── main.dart
├── navigation/
│   ├── app_tabs.dart                 # Shared tab index notifier
│   └── main_navigation.dart          # Custom animated bottom navigation
└── screens/
    ├── home/                         # Banner carousel, search, stadium cards
    ├── stadium_detail/               # Image slider, pitch specs, contact & book
    ├── booking/                      # 5-day date & hourly time-slot booking
    ├── order/                        # Order list, payment countdown, bottom sheets
    ├── store/                        # Gear catalog, product details, cart manager
    ├── profile/                      # User profile & app preferences
    └── notification_screen.dart      # Notifications center

assets/
└── images/
```

## 📌 Notes

- The app interface is currently in **Uzbek**.
- Stadiums, products, and initial orders use bundled sample data.
- Platform folders for **Android, iOS, and Web** are included.

## 👨‍💻 Developer

**Jaloliddin Egamberdiyev**

- GitHub: [@jaloliddinegamberdiyevvv](https://github.com/jaloliddinegamberdiyevvv)
- Repository: [stadion-go-app](https://github.com/jaloliddinegamberdiyevvv/stadion-go-app)

---

<p align="center">Built with Flutter for football lovers. Demo version.</p>
