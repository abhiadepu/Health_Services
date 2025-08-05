# Firebase Setup Guide

This guide will help you set up Firebase for the Health Services App.

## Prerequisites
- Google account
- Firebase project access

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project"
3. Enter project name: "Health Services App"
4. Enable Google Analytics (optional)
5. Click "Create project"

## Step 2: Enable Authentication

1. In Firebase Console, go to "Authentication"
2. Click "Get started"
3. Go to "Sign-in method" tab
4. Enable "Email/Password"
5. Click "Save"

## Step 3: Set up Firestore Database

1. In Firebase Console, go to "Firestore Database"
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select a location close to your users
5. Click "Done"

## Step 4: Create Firestore Collections

Create the following collections in Firestore:

### Users Collection
```json
{
  "name": "string",
  "email": "string",
  "phone": "string",
  "createdAt": "timestamp",
  "lastLogin": "timestamp"
}
```

### Clinics Collection
```json
{
  "name": "string",
  "type": "string",
  "specialty": "string",
  "address": "string",
  "latitude": "number",
  "longitude": "number",
  "phone": "string",
  "email": "string",
  "hours": "string",
  "rating": "number",
  "isOpen": "boolean"
}
```

### Doctors Collection
```json
{
  "name": "string",
  "specialty": "string",
  "qualification": "string",
  "experience": "string",
  "phone": "string",
  "email": "string",
  "rating": "number",
  "isAvailable": "boolean"
}
```

### First Aid Tips Collection
```json
{
  "title": "string",
  "category": "string",
  "description": "string",
  "steps": ["array"],
  "warning": "string"
}
```

### Health Education Collection
```json
{
  "title": "string",
  "category": "string",
  "description": "string",
  "content": "string",
  "imageUrl": "string",
  "readTime": "string",
  "tips": ["array"],
  "warning": "string"
}
```

### Symptoms Collection
```json
{
  "name": "string",
  "category": "string",
  "severity": "string",
  "description": "string"
}
```

### Teleconsultations Collection
```json
{
  "userId": "string",
  "userName": "string",
  "userPhone": "string",
  "doctorId": "string",
  "specialty": "string",
  "symptoms": "string",
  "appointmentDate": "string",
  "appointmentTime": "string",
  "status": "string",
  "createdAt": "timestamp"
}
```

## Step 5: Configure Android App

1. In Firebase Console, click the Android icon
2. Enter package name: `com.example.health_services_app`
3. Enter app nickname: "Health Services App"
4. Click "Register app"
5. Download `google-services.json`
6. Place it in `android/app/` directory

## Step 6: Configure iOS App (if needed)

1. In Firebase Console, click the iOS icon
2. Enter bundle ID: `com.example.healthServicesApp`
3. Enter app nickname: "Health Services App"
4. Click "Register app"
5. Download `GoogleService-Info.plist`
6. Place it in `ios/Runner/` directory

## Step 7: Update Android Configuration

Add to `android/app/build.gradle`:
```gradle
dependencies {
    implementation platform('com.google.firebase:firebase-bom:32.7.0')
    implementation 'com.google.firebase:firebase-analytics'
}
```

Add to `android/build.gradle`:
```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

Add to `android/app/build.gradle`:
```gradle
apply plugin: 'com.google.gms.google-services'
```

## Step 8: Update iOS Configuration (if needed)

1. Add `GoogleService-Info.plist` to Xcode project
2. Update `ios/Podfile`:
```ruby
pod 'Firebase/Core'
pod 'Firebase/Auth'
pod 'Firebase/Firestore'
```

## Step 9: Security Rules

Set up Firestore security rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Public read access for health data
    match /clinics/{document} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    match /doctors/{document} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    match /first_aid_tips/{document} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    match /health_education/{document} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    match /symptoms/{document} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    // Users can create their own teleconsultations
    match /teleconsultations/{document} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Step 10: Test Configuration

1. Run the app: `flutter run`
2. Test authentication by creating a new account
3. Verify data is being saved to Firestore
4. Check that offline functionality works

## Troubleshooting

### Common Issues:
1. **Authentication not working**: Check if Email/Password is enabled in Firebase Console
2. **Database access denied**: Verify security rules are properly configured
3. **App crashes on startup**: Ensure `google-services.json` is in the correct location
4. **Build errors**: Make sure all Firebase dependencies are properly added

### Debug Tips:
- Use Firebase Console to monitor authentication and database activity
- Check Flutter console for detailed error messages
- Verify network connectivity for online features
- Test offline functionality by disabling internet connection

## Next Steps

1. Add sample data to Firestore collections
2. Configure Google Maps API for location services
3. Set up Firebase Analytics for usage tracking
4. Configure Firebase Cloud Messaging for notifications
5. Set up Firebase Storage for image uploads

## Security Considerations

- Review and customize security rules based on your requirements
- Implement proper data validation on both client and server
- Consider implementing role-based access control
- Regularly audit Firebase usage and costs
- Ensure compliance with healthcare data regulations (HIPAA, GDPR, etc.)

---

**Note**: This setup is for development purposes. For production deployment, ensure proper security measures and compliance with healthcare regulations. 