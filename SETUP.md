# Quick Setup Guide

## Step 1: Install Firebase CLI and FlutterFire CLI

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Install FlutterFire CLI
dart pub global activate flutterfire_cli
```

## Step 2: Configure Firebase in Your Project

```bash
# Navigate to your project directory
cd /path/to/Batch4_Flutter_Classes

# Run FlutterFire configure
flutterfire configure
```

This will:
- Show your Firebase projects
- Let you select or create a project
- Generate `firebase_options.dart` file
- Configure all platforms (iOS, Android, Web)

## Step 3: Initialize Firebase in main.dart

After running `flutterfire configure`, update `lib/main.dart`:

1. Uncomment the Firebase imports at the top:
```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
```

2. Uncomment the Firebase initialization:
```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

## Step 4: Enable Firestore in Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Click on **Firestore Database** in the left menu
4. Click **Create Database**
5. Choose **Start in test mode** (for learning)
6. Select your database location
7. Click **Enable**

## Step 5: Run the App

```bash
flutter pub get
flutter run
```

## Troubleshooting

### Error: "Firebase not initialized"
- Make sure you've run `flutterfire configure`
- Make sure you've uncommented the Firebase initialization code in `main.dart`
- Make sure `firebase_options.dart` exists in your `lib/` directory

### Error: "Permission denied"
- Check your Firestore security rules in Firebase Console
- For development, you can use test mode rules (allows read/write for 30 days)

### Error: "Collection not found"
- This is normal if you haven't added any data yet
- Use the "Add User" page to create your first document

## Next Steps

1. Explore the app features:
   - Add User page
   - View Users page
   - Query Examples page
   - Real-time Updates page
   - Error Handling page

2. Read the comprehensive guide in `README.md`

3. Experiment with different queries and operations

Happy Learning! 🚀

