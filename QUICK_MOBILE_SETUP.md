# 📱 Quick Mobile Setup Guide

## Indian Health Services App - Mobile Installation

### 🚀 **Step-by-Step Mobile Setup:**

#### **Step 1: Install Android Studio (5 minutes)**
1. **Download Android Studio:**
   - Go to: https://developer.android.com/studio
   - Click "Download Android Studio"
   - Choose Windows version

2. **Install Android Studio:**
   - Run the installer
   - Follow the setup wizard
   - Accept all default settings
   - Let it install Android SDK

3. **Launch Android Studio:**
   - Complete initial setup
   - Let it download additional components

#### **Step 2: Build APK (2 minutes)**
After Android Studio installation, run:
```bash
flutter build apk --release
```

#### **Step 3: Install on Phone (1 minute)**
1. **Copy APK:** From `build/app/outputs/flutter-apk/app-release.apk` to your phone
2. **Enable:** Settings → Security → "Install from Unknown Sources"
3. **Install:** Open the APK file on your phone

### 📱 **Alternative: USB Connection (Real-time development)**

1. **Enable Developer Options on your phone:**
   - Settings → About Phone → Tap "Build Number" 7 times
   - Settings → Developer Options → Enable "USB Debugging"

2. **Connect phone via USB**

3. **Run the app:**
   ```bash
   flutter run -d android
   ```

### 🏥 **What You'll Get on Mobile:**

✅ **Indian Health Services App** with:
- **16 Indian Languages** (Hindi, Telugu, Tamil, etc.)
- **Real Indian Hospitals** (Apollo, KIMS, Care)
- **Emergency Numbers** (100, 102, 101, 1091, 1098)
- **Telugu States Focus** (Hyderabad, Visakhapatnam, etc.)
- **Traditional Medicine** (Ayurveda, Homeopathy)
- **Offline Mode** (works without internet)

### 🆘 **Emergency Numbers (India):**
- **Police**: 100
- **Ambulance**: 102
- **Fire**: 101
- **Women Helpline**: 1091
- **Child Helpline**: 1098
- **COVID-19**: 1075
- **Mental Health**: 1800-599-0019

### 🏥 **Major Indian Hospitals:**
- Apollo Hospitals - Hyderabad
- KIMS Hospital - Secunderabad
- Care Hospital - Banjara Hills
- Rainbow Children's Hospital
- Fernandez Hospital - Hyderabad
- Yashoda Hospital - Secunderabad
- Continental Hospital - Gachibowli

### 🌐 **Supported Languages:**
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

### 🔧 **Troubleshooting:**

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

### 📋 **Prerequisites:**
- **Android Phone** (Android 5.0 or higher)
- **USB Cable** (for direct connection)
- **Android Studio** (for APK building)

### 📞 **Support:**
- Flutter docs: https://flutter.dev/docs
- Android Studio: https://developer.android.com/studio
- Device compatibility: Android 5.0+ required

---

**🎉 Once you install Android Studio, your Indian Health Services App will be ready for mobile!**

The app includes all the Indian features we developed:
- Telugu states and cities
- Indian hospitals and doctors
- Emergency numbers for India
- Multi-language support
- Traditional medicine options 