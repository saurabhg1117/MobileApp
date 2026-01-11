# Calculator App

A simple and beautiful calculator app built with Flutter for Android.

## Features

- Basic arithmetic operations (addition, subtraction, multiplication, division)
- Clean and modern UI
- Error handling for division by zero
- Expression display

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Android Studio or VS Code with Flutter extensions
- Android device or emulator

### Installation

1. Clone this repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## Building for Android

### Build APK
```bash
flutter build apk --release
```

### Build App Bundle
```bash
flutter build appbundle --release
```

## Codemagic Deployment

This project is configured for Codemagic CI/CD. To deploy:

1. Sign up for a free account at [codemagic.io](https://codemagic.io)
2. Connect your repository (GitHub, GitLab, or Bitbucket)
3. The `codemagic.yaml` file is already configured
4. Click "Start new build" to build and deploy your app
5. Download the APK or AAB file from the build artifacts

### Getting the APK on Your Phone

1. After Codemagic builds your app, download the APK from the build artifacts
2. Transfer the APK to your Android phone
3. Enable "Install from Unknown Sources" in your phone settings
4. Open the APK file and install

## Project Structure

```
.
├── lib/
│   └── main.dart          # Main app code
├── android/                # Android-specific files
├── pubspec.yaml           # Flutter dependencies
└── codemagic.yaml         # Codemagic CI/CD configuration
```

## License

This project is open source and available for personal use.

