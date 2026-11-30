# AI-Powered Fake Medicine Detection App

Professional medicine verification application built with Flutter for Android and iOS.

## Project Status: MVP (Minimum Viable Product)

This is Phase 2 of the development roadmap. The app includes core verification features:

- QR code and barcode scanning
- Medicine search by name, brand, manufacturer, registration number
- Basic rule-based risk assessment (0-100 score)
- Recall alerts
- PDF verification report generation
- Scan history (guest + registered users)
- English and Urdu language support
- Minimal admin dashboard

## Prerequisites

1. **Flutter SDK** - Install from https://docs.flutter.dev/get-started/install
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Android device/emulator** or **iOS device/simulator**

## Setup Instructions

### 1. Install Flutter SDK

Download and extract Flutter SDK to your system (e.g., `C:\flutter`).

Add Flutter to your PATH environment variable.

### 2. Configure local.properties

Copy the template and update the Flutter SDK path:

```powershell
Copy-Item local.properties.template local.properties
# Edit local.properties and set flutter.sdk to your Flutter installation path
```

### 3. Install Dependencies

```powershell
flutter pub get
```

### 4. Run the App

```powershell
# Connect an Android device or start an emulator, then:
flutter run
```

For web:
```powershell
flutter run -d web-server
```

## Project Structure

```
lib/
  main.dart                    # App entry point
  core/
    constants/
      app_constants.dart       # App-wide constants
    theme/
      app_theme.dart           # Design system (colors, typography)
  features/
    splash/                    # Splash screen
    onboarding/                # Language selection (English/Urdu)
    auth/                      # Guest entry
    home/                      # Home dashboard + navigation
    scan/                      # QR/barcode scanner + provider + model
    medicine/                  # Medicine search
    result/                    # Scan result screen
    report/                    # PDF report service
    history/                   # Scan history
    alerts/                    # Safety alerts
    profile/                   # Profile & settings
    admin/                     # Admin dashboard
android/                       # Android native code
ios/                           # iOS native code
assets/                        # Images, icons, fonts, translations
```

## MVP Features

| Feature | Status |
|--------|--------|
| Guest access (no registration required) | ✅ |
| QR code scanning & verification | ✅ |
| Barcode scanning & verification | ✅ |
| Medicine search | ✅ |
| Risk assessment (0-100, Low/Medium/High/Unknown) | ✅ |
| Recall alerts | ✅ |
| PDF verification report | ✅ |
| Scan history | ✅ |
| English + Urdu language support | ✅ |
| Minimal admin panel | ✅ |

## Important Disclaimers

- This app is a verification aid, NOT a medical certificate or government document.
- If a medicine is not in the database, it shows "UNKNOWN / INSUFFICIENT INFORMATION" — never "fake".
- Never treat missing data as proof of counterfeiting.
- Always consult a qualified pharmacist or doctor for medical advice.
- Legal, medical, and regulatory review is required before public launch (NEEDS SPECIALIST REVIEW).

## Future Phases

- Phase 3: AI packaging analysis, batch verification, duplicate detection
- Phase 4: Complaints, push notifications, offline mode
- Phase 5: Business dashboards, pharmacy locator, manufacturer partnerships
- Phase 6: Premium subscriptions, payments
- Phase 7: Pashto language, international expansion

## License

Proprietary - For internal use and pilot testing only.