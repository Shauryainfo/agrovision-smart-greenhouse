# Firebase Setup Guide for Greenhouse Smartech Enterprise

## 🚀 Quick Setup

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Firebase is Already Configured! ✅

Your project already has:
- ✅ `firebase_options.dart` - Platform-specific configurations
- ✅ `firebase.json` - Firebase project configuration
- ✅ `.firebaserc` - Project linking
- ✅ All platform configurations (Android, iOS, Web, Windows, macOS)

### 3. Initialize Firebase in Your App

Update your `lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/config/app_config.dart';
import 'core/utils/logger.dart';
import 'core/providers/simple_app_provider.dart';
import 'core/providers/weather_provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize Logger
  Logger.init();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  Logger.info('App initialization completed');
  
  runApp(
    ProviderScope(
      child: const GreenhouseSmartechApp(),
    ),
  );
}
```

## 📱 Platform-Specific Setup

### Android
- ✅ `google-services.json` should be in `android/app/`
- ✅ Firebase project: `greenhousesmartech-9bb33`
- ✅ Package name: `com.example.greenhouseSmartechEnterprise`

### iOS
- ✅ `GoogleService-Info.plist` should be in `ios/Runner/`
- ✅ Bundle ID: `com.example.greenhouseSmartechEnterprise`

### Web
- ✅ Firebase hosting configured
- ✅ Domain: `greenhousesmartech-9bb33.firebaseapp.com`

## 🔧 Available Firebase Services

### 1. Authentication
```dart
import 'package:firebase_auth/firebase_auth.dart';

// Sign in with email/password
await FirebaseAuth.instance.signInWithEmailAndPassword(
  email: 'user@example.com',
  password: 'password',
);
```

### 2. Firestore Database
```dart
import 'package:cloud_firestore/cloud_firestore.dart';

// Add document
await FirebaseFirestore.instance
  .collection('greenhouses')
  .add({
    'name': 'Greenhouse A',
    'temperature': 24.5,
    'humidity': 65.0,
  });
```

### 3. Storage
```dart
import 'package:firebase_storage/firebase_storage.dart';

// Upload file
final ref = FirebaseStorage.instance.ref('images/greenhouse.jpg');
await ref.putFile(file);
```

### 4. Messaging (Push Notifications)
```dart
import 'package:firebase_messaging/firebase_messaging.dart';

// Request permission
await FirebaseMessaging.instance.requestPermission();
```

## 🏗️ Project Structure

```
flutter_app/
├── lib/
│   ├── firebase_options.dart          # ✅ Generated config
│   ├── main.dart                      # 🔄 Add Firebase init
│   └── core/
│       ├── services/
│       │   ├── firebase_service.dart  # 🔄 Create this
│       │   ├── auth_service.dart      # 🔄 Create this
│       │   └── database_service.dart  # 🔄 Create this
│       └── providers/
│           └── firebase_providers.dart # 🔄 Create this
├── android/app/
│   └── google-services.json          # ✅ Should exist
├── ios/Runner/
│   └── GoogleService-Info.plist      # ✅ Should exist
└── firebase.json                     # ✅ Project config
```

## 🔄 Next Steps

1. **Install Dependencies**: Run `flutter pub get`
2. **Update main.dart**: Add Firebase initialization
3. **Create Services**: Build Firebase service classes
4. **Test Connection**: Verify Firebase connectivity
5. **Add Features**: Implement authentication, database, etc.

## 🛠️ Troubleshooting

### Common Issues:

1. **"Target of URI doesn't exist"**
   - Run `flutter pub get` to install dependencies

2. **"Firebase not initialized"**
   - Ensure Firebase.initializeApp() is called before using Firebase services

3. **"Permission denied"**
   - Check Android/iOS permissions in respective platform folders

4. **"Project not found"**
   - Verify `.firebaserc` contains correct project ID

## 📊 Firebase Console

- **Project ID**: `greenhousesmartech-9bb33`
- **Console URL**: https://console.firebase.google.com/project/greenhousesmartech-9bb33
- **Authentication**: Email/Password enabled
- **Firestore**: Database created
- **Storage**: Bucket configured
- **Hosting**: Web app deployed

## 🎯 Ready to Use!

Your Firebase project is fully configured and ready for:
- ✅ User Authentication
- ✅ Real-time Database
- ✅ File Storage
- ✅ Push Notifications
- ✅ Analytics
- ✅ Crash Reporting

Just add the initialization code to `main.dart` and start building! 