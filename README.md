
# Avgc Smart Green House

A comprehensive enterprise-grade greenhouse management mobile application with AI, IoT, and workflow automation capabilities.

## 🌱 Overview

Avgc Smart Green House is a modern Flutter application designed for professional greenhouse management. It provides real-time monitoring, AI-powered insights, weather integration, and comprehensive analytics for optimal crop management.

## ✨ Features

### 🔐 Authentication & Security
- **Firebase Authentication** with email/password
- **Secure session management**
- **Input validation and sanitization**
- **Password strength validation**
- **User profile management**

### 🌿 Greenhouse Management
- **Real-time monitoring** of temperature, humidity, and light levels
- **Multi-greenhouse support** with individual tracking
- **Automated alerts** for critical conditions
- **Historical data analysis** and trends

### 🌤️ Weather Integration
- **Real-time weather data** from multiple sources
- **Weather forecasting** for planning
- **Location-based weather** for each greenhouse
- **Weather impact analysis** on crop health

### 🤖 AI Assistant
- **Intelligent recommendations** for optimal conditions
- **Predictive analytics** for crop yields
- **Automated workflow suggestions**
- **Natural language interaction**

### 📊 Analytics & Reporting
- **Comprehensive dashboards** with real-time data
- **Customizable charts** and graphs
- **Export capabilities** for reports
- **Performance metrics** and insights

### 📱 Offline Support
- **Offline data persistence** with Hive
- **Automatic synchronization** when online
- **Cache management** for optimal performance
- **Conflict resolution** for data updates

### 🔔 Notifications
- **Push notifications** for critical alerts
- **Local notifications** for offline scenarios
- **Customizable notification preferences**
- **Scheduled notifications** for maintenance

### 🛡️ Error Handling & Validation
- **Centralized error handling** with user-friendly messages
- **Comprehensive input validation**
- **Retry mechanisms** for failed operations
- **Performance monitoring** and optimization

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** (>=3.10.0)
- **Dart SDK** (>=3.0.0)
- **Android Studio** or **VS Code**
- **Firebase Project** (for backend services)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/avgc_smart_greenhouse.git
   cd avgc_smart_greenhouse
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Firebase**
   - Create a new Firebase project
   - Enable Authentication, Firestore, and Storage
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate platform directories

4. **Configure environment variables**
   ```bash
   # Create environment file
   cp .env.example .env
   
   # Edit .env with your configuration
   FIREBASE_API_KEY=your_api_key
   FIREBASE_PROJECT_ID=your_project_id
   WEATHER_API_KEY=your_weather_api_key
   ```

5. **Run the application**
   ```bash
   flutter run
   ```

### Platform Setup

#### Android
- Minimum SDK: API 21 (Android 5.0)
- Target SDK: API 33 (Android 13)
- Permissions: Location, Camera, Storage

#### iOS
- Minimum iOS: 12.0
- Permissions: Location, Camera, Photo Library

## 🏗️ Architecture

### Project Structure
```
lib/
├── core/                    # Core application logic
│   ├── config/             # Configuration files
│   ├── providers/          # State management
│   ├── services/           # Business logic services
│   ├── theme/              # App theming
│   └── utils/              # Utility functions
├── shared/                 # Shared components
│   ├── models/             # Data models
│   └── widgets/            # Reusable widgets
└── main.dart              # Application entry point
```

### State Management
- **Riverpod** for state management
- **Provider pattern** for dependency injection
- **Repository pattern** for data access

### Data Flow
1. **UI Layer** → **Providers** → **Services** → **APIs/Database**
2. **Real-time updates** via Firebase streams
3. **Offline support** with local caching
4. **Error handling** with user-friendly messages

## 🔧 Configuration

### App Configuration
Edit `lib/core/config/app_config.dart` to customize:
- API endpoints
- Timeout settings
- Cache expiration
- Feature flags

### Theme Configuration
Customize the app theme in `lib/core/theme/app_theme.dart`:
- Color schemes
- Typography
- Component styles

## 📱 Usage

### Demo Credentials
For testing purposes, use these demo credentials:
- **Email:** admin@avgc.com
- **Password:** admin123

### Key Features Usage

#### Adding a Greenhouse
1. Navigate to Greenhouses screen
2. Tap the "+" button
3. Fill in greenhouse details
4. Save to create new greenhouse

#### Monitoring Conditions
1. Select a greenhouse from the list
2. View real-time sensor data
3. Check historical trends
4. Set up alerts for critical conditions

#### AI Assistant
1. Open AI Assistant from the main menu
2. Ask questions about your greenhouse
3. Get intelligent recommendations
4. View predictive analytics

## 🧪 Testing

### Running Tests
```bash
# Unit tests
flutter test

# Widget tests
flutter test test/widget_test.dart

# Integration tests
flutter test integration_test/
```

### Test Coverage
```bash
# Generate coverage report
flutter test --coverage

# View coverage in browser
genhtml coverage/lcov.info -o coverage/html
```

## 📊 Performance

### Monitoring
The app includes built-in performance monitoring:
- **Operation timing** for critical functions
- **Memory usage** tracking
- **Performance events** logging
- **Optimization recommendations**

### Optimization Tips
1. **Use caching** for frequently accessed data
2. **Implement pagination** for large datasets
3. **Optimize images** and assets
4. **Monitor memory usage** regularly

## 🔒 Security

### Best Practices
- **Input validation** on all user inputs
- **Secure API communication** with HTTPS
- **Token-based authentication**
- **Data encryption** for sensitive information

### Privacy
- **User data protection** with encryption
- **Minimal data collection** policy
- **GDPR compliance** features
- **Data retention** policies

## 🚀 Deployment

### Android
```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

### iOS
```bash
# Build for iOS
flutter build ios --release
```

### Web
```bash
# Build for web
flutter build web --release
```

## 📈 Analytics

### Built-in Analytics
- **User engagement** tracking
- **Feature usage** analytics
- **Performance metrics**
- **Error reporting**

### Custom Events
Track custom events for business insights:
```dart
AnalyticsService().logEvent('greenhouse_created', {
  'greenhouse_id': greenhouse.id,
  'location': greenhouse.location,
});
```

## 🔧 Troubleshooting

### Common Issues

#### Firebase Configuration
- Ensure Firebase project is properly configured
- Check API keys and project settings
- Verify authentication rules

#### Location Services
- Check device location permissions
- Ensure location services are enabled
- Handle permission denial gracefully

#### Network Issues
- Implement offline mode with cached data
- Add retry mechanisms for failed requests
- Show appropriate error messages

### Debug Mode
Enable debug mode for development:
```dart
// In app_config.dart
static bool get enableDebugMode => true;
```

## 🤝 Contributing

### Development Setup
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new features
5. Submit a pull request

### Code Style
- Follow Dart/Flutter conventions
- Use meaningful variable names
- Add comments for complex logic
- Maintain consistent formatting

### Testing
- Write unit tests for business logic
- Add widget tests for UI components
- Ensure good test coverage

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

### Documentation
- [API Documentation](API_DOCUMENTATION.md)
- [Firebase Setup Guide](FIREBASE_SETUP.md)
- [Location Debug Guide](LOCATION_DEBUG.md)

### Contact
- **Email:** support@avgc.com
- **Issues:** [GitHub Issues](https://github.com/your-username/avgc_smart_greenhouse/issues)
- **Discussions:** [GitHub Discussions](https://github.com/your-username/avgc_smart_greenhouse/discussions)

## 🙏 Acknowledgments

- **Flutter Team** for the amazing framework
- **Firebase** for backend services
- **Riverpod** for state management
- **OpenWeatherMap** for weather data
- **Community contributors** for feedback and suggestions

---

**Version:** 1.0.0  
**Last Updated:** December 2024  
**Maintainer:** Avgc Smart Green House Development Team
