# TeleMedicine Kiosk App

A Flutter-based Android kiosk application for telemedicine services with native Android integration.

## Features

### Core Requirements ✅
- **Splash Screen & Login**: Hardcoded credentials (admin/kiosk123)
- **Home Screen**: Two main buttons - Book Appointment & Doctor Status
- **Real-time Doctor Status**: Firebase integration for live updates
- **Auto-boot**: App launches automatically on device reboot
- **Kiosk Mode**: Uses native Android `startLockTask()` to prevent user exit
- **Backend Integration**: Firebase for data storage and real-time updates

### Bonus Features ✅
- **Auto-lock**: 2-minute inactivity timer returns to login
- **Theme Switching**: Light/Dark mode toggle
- **Clean UI**: Modern, responsive design with Material Design
- **Error Handling**: Comprehensive error handling and user feedback

## Project Structure

```
lib/
├── models/           # Data models (Doctor, Appointment)
├── services/         # Business logic services
│   ├── auth_service.dart
│   ├── firebase_service.dart
│   ├── kiosk_service.dart
│   └── theme_service.dart
├── screens/          # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── doctor_status_screen.dart
│   └── appointment_screen.dart
├── widgets/          # Reusable UI components
├── utils/            # Utility functions
└── main.dart         # App entry point

android/
└── app/src/main/
    ├── kotlin/com/example/telemedicine_kiosk/
    │   ├── MainActivity.kt      # Kiosk mode implementation
    │   └── BootReceiver.kt      # Auto-start on boot
    └── AndroidManifest.xml      # Permissions and receivers
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0+)
- Android Studio
- Android device or emulator

### Installation

1. **Clone and navigate to project**:
   ```bash
   cd telemedicine_kiosk
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

### Demo Credentials
- **Username**: `admin`
- **Password**: `kiosk123`

## Technical Implementation

### Kiosk Mode
- Uses Android's `startLockTask()` API
- Disables back button and home button
- Prevents user from leaving the app
- Auto-starts on device boot

### Real-time Updates
- Firebase Realtime Database for doctor status
- WebSocket-like functionality for live updates
- Mock data initialization for demo purposes

### Native Integration
- Platform channels for Flutter ↔ Android communication
- Boot receiver for auto-start functionality
- Activity lifecycle management

### State Management
- Provider pattern for theme management
- SharedPreferences for authentication persistence
- Firebase streams for real-time data

## Security Features

- Kiosk mode prevents unauthorized access
- Auto-logout on inactivity
- Hardcoded credentials for demo (production should use proper auth)
- App stays in foreground at all times

## Testing

The app includes mock data for testing:
- 3 sample doctors with different availability statuses
- Real-time status updates
- Appointment booking functionality

## Production Considerations

1. **Firebase Setup**: Replace demo Firebase config with real project
2. **Authentication**: Implement proper user authentication
3. **Security**: Add proper API security and data validation
4. **Device Management**: Implement device enrollment and management
5. **Updates**: Add auto-update mechanism for APK updates

## Troubleshooting

### Kiosk Mode Not Working
- Ensure device supports lock task mode
- Check if device is in device owner mode
- Verify permissions in AndroidManifest.xml

### Firebase Connection Issues
- Check internet connectivity
- Verify Firebase configuration
- Ensure Firebase project is properly set up

### Boot Receiver Not Working
- Check if app has RECEIVE_BOOT_COMPLETED permission
- Verify receiver is properly registered in manifest
- Test on physical device (emulators may not support boot events)

## License

This project is created for demonstration purposes as part of an Android developer assignment.
