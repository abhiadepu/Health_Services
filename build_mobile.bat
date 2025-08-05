@echo off
echo ========================================
echo    Indian Health Services App
echo    Mobile APK Builder
echo ========================================
echo.

echo Checking Flutter installation...
flutter --version

echo.
echo Building APK for mobile...
flutter build apk --release

echo.
echo ========================================
echo APK Build Complete!
echo.
echo Your APK file is located at:
echo build\app\outputs\flutter-apk\app-release.apk
echo.
echo To install on your phone:
echo 1. Copy the APK file to your phone
echo 2. Enable "Install from Unknown Sources" in settings
echo 3. Open the APK file and install
echo ========================================
pause 