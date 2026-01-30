# Agent Mobile Application

This is a Flutter application designed for agents to access website information on mobile devices. The app features real-time synchronization, offline capabilities, and a beautiful UI that matches your website's color scheme.

## Features

- **Agent Login**: Secure authentication system
- **Real-time Data Sync**: Syncs every 5 minutes when online
- **Offline Mode**: Works seamlessly without internet connection
- **Local Storage**: Data stored locally for fast access
- **Splash Screen**: Customizable with your logo and messages
- **Performance Optimized**: Fast loading and smooth experience

## Setup Instructions

### 1. Update API Configuration

Update the `baseUrl` in `/lib/services/api_service.dart` with your actual website API endpoint:

```dart
static const String baseUrl = 'https://yourwebsite.com/api'; // TODO: Update with your actual API endpoint
```

### 2. Customize Color Scheme

To match your website's color scheme, update the color values in these files:

- `/lib/screens/splash_screen.dart` - Line 30: `backgroundColor: Color(0xFF6200EE)`
- `/lib/screens/login_screen.dart` - Line 17: `backgroundColor: Color(0xFF6200EE)` and Line 26: gradient colors
- `/lib/screens/dashboard_screen.dart` - Line 72: `backgroundColor: Color(0xFF6200EE)` and Line 85: gradient colors

### 3. Add Your Logo

Place your logo image in the `assets/images/` folder and update the splash screen:

```dart
// In lib/screens/splash_screen.dart
Image.asset(
  'assets/images/your_logo.png', // Replace with your logo path
  width: 150,
  height: 150,
),
```

### 4. Customize Splash Screen Messages

Edit the text in `/lib/screens/splash_screen.dart` around lines 45-55:

```dart
Text(
  'Your App Name Here', // Change this
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  ),
),
SizedBox(height: 10),
Text(
  'Your tagline here', // Change this
  style: TextStyle(
    fontSize: 16,
    color: Colors.white70,
  ),
),
```

### 5. API Integration

The app expects the following API endpoints from your website:

- `POST /auth/login` - Login endpoint expecting {email, password} and returning {success, data: {user, token}}
- `GET /agents/{userId}` - Get agent data
- `POST /agents/{userId}/sync` - Sync agent data
- `GET /ping` - Connectivity check

## Running the App

1. Make sure you have Flutter installed
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to launch the app

## Key Components

### Splash Screen
- Located at: `lib/screens/splash_screen.dart`
- Duration: 3 seconds (adjust in `_SplashScreenState`)
- Logo placement: Replace placeholder with your own logo
- Custom messages: Edit the text widgets

### Login System
- Located at: `lib/screens/login_screen.dart`
- Validates email format and requires password
- Stores JWT token and user data locally
- Redirects to dashboard upon successful login

### Real-time Synchronization
- Located at: `lib/services/data_sync_service.dart`
- Syncs every 5 minutes (configurable in `dashboard_screen.dart`)
- Works offline - stores data locally until connection is restored
- Automatic sync when connection is restored

### Local Storage
- Uses SQLite database for complex data
- Uses SharedPreferences for simple data
- Handles offline scenarios gracefully

## Customization Points

### Splash Screen
- Path: `lib/screens/splash_screen.dart`
- Logo: Replace the Container with Image.asset
- Colors: Update the background color and text colors
- Messages: Modify the Text widgets

### Color Scheme
- Primary color: `Color(0xFF6200EE)` - Replace with your brand color
- Secondary color: `Color(0xFF3700B3)` - Replace with your secondary brand color
- Applied throughout the app in screens and widgets

### Offline Capabilities
- All critical data is stored locally
- Sync happens automatically when online
- Users can continue working offline

## Dependencies

- http: For API calls
- shared_preferences: For local storage of simple data
- sqflite: For local database storage
- provider: For state management
- connectivity_plus: For network status detection
- flutter_offline: For offline UI handling

For any questions or support, please contact the development team.