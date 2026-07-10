# 🚀 StudyMate Complete Setup Guide

## Step 1: Clone Repository
```bash
git clone https://github.com/ghodkeyash207/StudyMate.git
cd StudyMate
flutter pub get
```

## Step 2: Firebase Setup
1. Go to https://firebase.google.com/
2. Create new project named "StudyMate"
3. Enable Authentication (Email/Password)
4. Create Firestore Database
5. Run: `flutterfire configure`

## Step 3: Get Gemini API Key
1. Visit https://ai.google.dev/
2. Click "Get API Key"
3. Copy your FREE API key
4. Open `lib/config/gemini_config.dart`
5. Replace `YOUR_API_KEY` with your actual key

## Step 4: Deploy Firestore Security Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{document=**} {
      allow read: if request.auth.uid == document;
      allow write: if request.auth.uid == document;
    }
    match /videos/{document=**} {
      allow read: if request.auth != null;
    }
  }
}
```

## Step 5: Add Sample Video Data
In Firebase Console → Firestore → Create Collection "videos" → Add:
```json
{
  "board": "CBSE",
  "grade": "10",
  "subject": "Mathematics",
  "chapter": "Algebra",
  "topic": "Linear Equations",
  "title": "Linear Equations Explained",
  "description": "Learn linear equations step by step",
  "videoUrl": "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
  "thumbnailUrl": "https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg",
  "duration": 600,
  "difficulty": "easy",
  "rating": 4.8,
  "views": 1000,
  "language": "en",
  "uploadedDate": "2024-01-15",
  "tags": ["algebra", "equations"]
}
```

## Step 6: Run the App
```bash
flutter run
```

## Step 7: Build for Play Store
```bash
# Create keystore
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10950 -alias upload

# Build AAB
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

## Step 8: Build for App Store
```bash
flutter build ios --release
```

## Firestore Security Rules

Add these rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    function isAuth() {
      return request.auth != null;
    }
    
    // Users
    match /users/{uid=**} {
      allow read: if isAuth() && request.auth.uid == uid;
      allow create: if isAuth();
      allow update: if isAuth() && request.auth.uid == uid;
      allow delete: if false;
    }
    
    // Videos (read-only)
    match /videos/{document=**} {
      allow read: if isAuth();
      allow write: if false;
    }
  }
}
```

## Troubleshooting

**API Key Error?**
- Get key from https://ai.google.dev/
- Add to `lib/config/gemini_config.dart`

**Firebase Error?**
- Run `flutterfire configure`
- Check Firebase project is created

**Build Error?**
- Run `flutter clean`
- Run `flutter pub get`

## Next Steps
- Add more video content
- Customize theme colors
- Add more features
- Deploy to Play Store & App Store