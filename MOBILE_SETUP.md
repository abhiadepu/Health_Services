# 📱 Mobile App Setup Guide

## Indian Health Services App - Mobile Installation

### 🚀 Quick Setup Options:

#### **Option 1: Direct APK Installation (Easiest)**

1. **Run the build script:**
   ```bash
   build_mobile.bat
   ```

2. **Install on your phone:**
   - Copy `build/app/outputs/flutter-apk/app-release.apk` to your phone
   - Enable "Install from Unknown Sources" in Android settings
   - Open the APK file and install

#### **Option 2: USB Debugging (Recommended for development)**

1. **Enable Developer Options on Android:**
   - Settings → About Phone → Tap "Build Number" 7 times
   - Settings → Developer Options → Enable "USB Debugging"

2. **Connect phone via USB**

3. **Run the app:**
   ```bash
   flutter run -d android
   ```

#### **Option 3: Android Studio Setup (For full development)**

1. **Install Android Studio:**
   - Download from: https://developer.android.com/studio
   - Install and follow setup wizard

2. **Configure Flutter:**
   ```bash
   flutter doctor
   flutter config --android-sdk <path-to-android-sdk>
   ```

3. **Build and run:**
   ```bash
   flutter build apk --release
   flutter install
   ```

### 📋 Prerequisites:

- **Android Phone** (Android 5.0 or higher)
- **USB Cable** (for direct connection)
- **Android Studio** (for full development setup)

### 🔧 Troubleshooting:

#### **If APK build fails:**
```bash
flutter clean
flutter pub get
flutter build apk --release
```

#### **If device not detected:**
1. Check USB cable connection
2. Enable USB debugging
3. Install phone drivers on PC
4. Try different USB ports

#### **If installation fails:**
1. Enable "Install from Unknown Sources"
2. Disable Play Protect temporarily
3. Check APK file integrity

### 📱 App Features on Mobile:

✅ **Indian Localization** - 16 Indian languages  
✅ **Telugu States Focus** - Real Indian hospitals  
✅ **Emergency Services** - Indian emergency numbers  
✅ **Health Directory** - Apollo, KIMS, Care Hospitals  
✅ **Teleconsultation** - Indian doctor specialties  
✅ **Offline Mode** - Works without internet  
✅ **Traditional Medicine** - Ayurveda, Homeopathy support  

### 🏥 Major Indian Hospitals Included:

- Apollo Hospitals - Hyderabad
- KIMS Hospital - Secunderabad  
- Care Hospital - Banjara Hills
- Rainbow Children's Hospital
- Fernandez Hospital - Hyderabad
- Yashoda Hospital - Secunderabad
- Continental Hospital - Gachibowli

### 🆘 Emergency Numbers (India):

- **Police**: 100
- **Ambulance**: 102  
- **Fire**: 101
- **Women Helpline**: 1091
- **Child Helpline**: 1098
- **COVID-19**: 1075
- **Mental Health**: 1800-599-0019

### 🌐 Supported Languages:

1. **English** - Default
2. **Hindi** - हिंदी
3. **Telugu** - తెలుగు
4. **Tamil** - தமிழ்
5. **Kannada** - ಕನ್ನಡ
6. **Malayalam** - മലയാളം
7. **Marathi** - मराठी
8. **Gujarati** - ગુજરાતી
9. **Bengali** - বাংলা
10. **Punjabi** - ਪੰਜਾਬੀ
11. **Odia** - ଓଡ଼ିଆ
12. **Assamese** - অসমীয়া
13. **Manipuri** - মৈতৈলোন্
14. **Konkani** - कोंकणी
15. **Sanskrit** - संस्कृतम्
16. **Urdu** - اردو

### 📞 Support:

For any issues with mobile setup, check:
- Flutter documentation: https://flutter.dev/docs
- Android Studio setup: https://developer.android.com/studio
- Device compatibility: Android 5.0+ required

---

**🎉 Your Indian Health Services App is ready for mobile!** 