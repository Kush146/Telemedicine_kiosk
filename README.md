#  TeleMedicine Kiosk

A Flutter-based Android kiosk application for telemedicine services with native Android integration.

##  Quick Start

```bash
# Install dependencies
flutter pub get

# Run on web 
flutter run -d chrome

# Build Android APK
./scripts/build_apk.sh
```

##  Demo Credentials
- **Username:** `admin`
- **Password:** `kiosk123`

##  Project Structure
```
telemedicine_kiosk/
├── README.md                    
├── lib/                      
│   ├── models/                 
│   ├── services/              
│   ├── screens/         
│   └── main.dart              
├── android/                  
├── config/                    
│   ├── pubspec.yaml           
│   ├── analysis_options.yaml  
│   ├── .metadata              
│   └── .gitignore             
├── docs/                      
│   ├── README.md            
│   ├── PROJECT_SUMMARY.md     
│   └── PROJECT_CLEANUP_SUMMARY.md
└── scripts/                   
    └── build_apk.sh           
```

##  Documentation
- [Complete Documentation](docs/README.md)
- [Project Summary](docs/PROJECT_SUMMARY.md)
- [Cleanup Summary](docs/PROJECT_CLEANUP_SUMMARY.md)

## Features
- Kiosk Mode with auto-boot
-  Real-time doctor status
-  Appointment booking
-  Theme switching
-  Auto-lock security
-  Clean Material Design UI

## 🛠Configuration
All configuration files are located in the `config/` folder:
- Dependencies and project settings
- Code analysis rules
- Git ignore patterns
- Flutter metadata

##  Native Integration
The `android/` folder contains:
- Kotlin source code for kiosk mode
- Android manifest with permissions
- Boot receiver for auto-start
- Native platform channels

---
**Ready for production deployment!**
