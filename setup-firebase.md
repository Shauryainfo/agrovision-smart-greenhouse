# Firebase Setup Guide for Greenhouse Smartech Flutter App

## Error Fix: FlutterFire CLI Not Found

The error `flutterfire : The term 'flutterfire' is not recognized` occurs because the FlutterFire CLI is not installed on your system.

## Solution: Install FlutterFire CLI

### Step 1: Install FlutterFire CLI
```bash
# Install FlutterFire CLI globally
dart pub global activate flutterfire_cli

# Or using npm (alternative)
npm install -g firebase-tools
```

### Step 2: Verify Installation
```bash
# Check if flutterfire is now available
flutterfire --version

# If still not found, add Dart pub global bin to PATH
# Windows (PowerShell)
$env:PATH += ";$env:USERPROFILE\AppData\Local\Pub\Cache\bin"

# Windows (Command Prompt)
set PATH=%PATH%;%USERPROFILE%\AppData\Local\Pub\Cache\bin

# macOS/Linux
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### Step 3: Configure Firebase (Optional)
If you want to use Firebase services:

```bash
# Login to Firebase
firebase login

# Configure FlutterFire for your project
cd flutter_app
flutterfire configure --project=greenhousesmartech
```

## Alternative: Run Without Firebase

Since our Flutter app is designed to work without Firebase dependencies, you can run it directly:

### Quick Start (No Firebase Required)
```bash
cd flutter_app
flutter pub get
flutter run
```

### Remove Firebase Dependencies (If Needed)
If you encounter Firebase-related errors, you can remove Firebase dependencies from `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
  # Remove these if not using Firebase:
  # firebase_core: ^2.24.2
  # firebase_auth: ^4.15.2
  # firebase_messaging: ^14.7.6
```

## Firebase Configuration Files

If you do set up Firebase, the following files will be created:

### Android Configuration
- `android/app/google-services.json`

### iOS Configuration  
- `ios/Runner/GoogleService-Info.plist`

### Web Configuration
- `web/index.html` (Firebase config will be added)

### Firebase Options (Auto-generated)
- `lib/firebase_options.dart`

## Environment Setup Script

Create a `.env` file in the flutter_app directory:

```env
# Firebase Configuration (Optional)
FIREBASE_PROJECT_ID=greenhousesmartech
FIREBASE_API_KEY=your-api-key-here
FIREBASE_AUTH_DOMAIN=greenhousesmartech.firebaseapp.com
FIREBASE_STORAGE_BUCKET=greenhousesmartech.appspot.com

# Backend API Configuration
API_BASE_URL=http://localhost:5001/api
WS_URL=ws://localhost:5001/ws

# Feature Flags
ENABLE_FIREBASE=false
ENABLE_OFFLINE_MODE=true
ENABLE_ANALYTICS=false
```

## Troubleshooting

### Issue 1: PATH not updated
```bash
# Windows: Restart PowerShell/Command Prompt after adding to PATH
# Or run this in current session:
$env:PATH += ";$env:USERPROFILE\AppData\Local\Pub\Cache\bin"
```

### Issue 2: Dart not found
```bash
# Make sure Flutter is properly installed
flutter doctor

# If Dart is missing, reinstall Flutter
```

### Issue 3: Permission errors
```bash
# Windows: Run as Administrator
# macOS/Linux: Use sudo if needed
sudo dart pub global activate flutterfire_cli
```

### Issue 4: Firebase project doesn't exist
```bash
# Create Firebase project first at https://console.firebase.google.com
# Then run the configure command
```

## Running the App Without Firebase

The Flutter app is designed to work without Firebase. Simply run:

```bash
cd flutter_app
flutter pub get
flutter run
```

The app will use:
- Local storage instead of Firebase Auth
- Mock services instead of Firebase services
- Local configuration instead of remote config

## Next Steps

1. **For Development**: Run the app without Firebase using `flutter run`
2. **For Production**: Set up Firebase project and configure properly
3. **For Enterprise**: Integrate with your existing authentication system

The app is fully functional without Firebase and can be extended with Firebase features later as needed.
