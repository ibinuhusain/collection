# Agent App Setup Guide

This document provides step-by-step instructions to configure the Flutter agent application with your existing website.

## Prerequisites

- Flutter SDK installed on your development machine
- Access to your website's API endpoints
- Your website's color scheme specifications
- Logo image file for the splash screen

## Step 1: Update API Configuration

1. Open `/lib/services/api_service.dart`
2. Find line 6 with the base URL:
   ```dart
   static const String baseUrl = 'https://yourwebsite.com/api';
   ```
3. Replace with your actual API endpoint:
   ```dart
   static const String baseUrl = 'https://youractualwebsite.com/api';
   ```

## Step 2: Customize Color Scheme

Replace the default colors with your website's brand colors:

### Primary Color (Used throughout the app)
- File: `lib/screens/splash_screen.dart` - Line 30
- File: `lib/screens/login_screen.dart` - Line 17 and 26
- File: `lib/screens/dashboard_screen.dart` - Line 72 and 85

Example:
```dart
// Replace this
backgroundColor: Color(0xFF6200EE)
// With your primary color
backgroundColor: Color(0xFF[your_hex_color])
```

### Secondary Color (Used in gradients)
- Same files as above for gradient definitions

## Step 3: Add Your Logo

1. Place your logo image file in `/assets/images/`
2. Update the splash screen in `lib/screens/splash_screen.dart`
3. Replace the placeholder container (around line 35) with:
   ```dart
   Image.asset(
     'assets/images/your_logo_filename.png', // Replace with your logo filename
     width: 150,
     height: 150,
   ),
   ```
4. Update `pubspec.yaml` to include your assets:
   ```yaml
   flutter:
     assets:
       - assets/images/
   ```

## Step 4: Customize Splash Screen Messages

In `lib/screens/splash_screen.dart`, update the text widgets around lines 45-55:

```dart
Text(
  'Your App Name', // Replace with your app name
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  ),
),
SizedBox(height: 10),
Text(
  'Your tagline or subtitle', // Replace with your tagline
  style: TextStyle(
    fontSize: 16,
    color: Colors.white70,
  ),
),
```

## Step 5: Verify API Endpoints

Ensure your website has the following API endpoints implemented:

### Authentication
- `POST /auth/login`
  - Expects: `{email: "...", password: "..."}`
  - Returns: `{success: true, data: {user: {...}, token: "..."}}`

### Agent Data
- `GET /agents/{userId}`
  - Headers: `Authorization: Bearer {token}`
  - Returns: Agent-specific data

### Data Sync
- `POST /agents/{userId}/sync`
  - Headers: `Authorization: Bearer {token}`
  - Expects: Data to sync
  - Returns: Sync confirmation

### Connectivity Check
- `GET /ping`
  - Simple health check endpoint

## Step 6: Install Dependencies

Run the following command in the project root:
```bash
flutter pub get
```

## Step 7: Build and Run

```bash
# For Android
flutter run

# For iOS
flutter run
```

## Optional: Customize Sync Interval

To change the synchronization interval from 5 minutes to another value:

1. Open `lib/screens/dashboard_screen.dart`
2. Find the Timer.periodic call in initState():
   ```dart
   _syncTimer = Timer.periodic(Duration(minutes: 5), (timer) {
   ```
3. Change the minutes value to your preferred interval

## Troubleshooting

### Common Issues:

1. **API Connection Errors**: Verify your API endpoint URL and ensure CORS is configured properly
2. **Splash Screen Not Showing Logo**: Check that the image path is correct in pubspec.yaml
3. **Sync Not Working**: Verify that your sync endpoint accepts the expected data format
4. **Color Mismatch**: Double-check that you've updated all instances of the default colors

### Debugging Tips:

- Enable Flutter logging to see API responses
- Check that your API returns data in the expected format
- Verify that offline functionality works by testing without internet connection

## Additional Customization Options

### Changing Splash Screen Duration
In `lib/screens/splash_screen.dart`, modify the Timer duration in initState():
```dart
Timer(Duration(seconds: 3), () { // Change 3 to desired seconds
```

### Adding More Stats Cards
Modify `lib/widgets/agent_stats_card.dart` to display additional metrics from your API

### Enhancing Task Display
Update `lib/widgets/task_list_widget.dart` to show your specific task types and data

## Production Considerations

1. **Security**: Ensure your API endpoints are secured with proper authentication
2. **Performance**: Optimize your API responses to load quickly
3. **Privacy**: Follow privacy regulations for data storage and transmission
4. **Testing**: Thoroughly test both online and offline functionality

Once you've completed these steps, your agent app will be fully integrated with your website and ready for deployment!