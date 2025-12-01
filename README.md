# Google Maps Flutter Integration Tutorial

A comprehensive Flutter tutorial demonstrating various Google Maps features and implementations.

## Table of Contents

- [Introduction](#introduction)
- [Why Google Maps?](#why-google-maps)
- [Prerequisites](#prerequisites)
- [Setup Instructions](#setup-instructions)
  - [1. Get Google Maps API Key](#1-get-google-maps-api-key)
  - [2. Install the Package](#2-install-the-package)
  - [3. Configure Android](#3-configure-android)
  - [4. Configure iOS](#4-configure-ios)
- [Features Covered](#features-covered)
- [Running the Project](#running-the-project)

## Introduction

Google Maps is one of the most popular mapping services in the world, and integrating it into Flutter applications allows you to create powerful location-based features. This tutorial covers everything from basic integration to advanced features like custom markers, polylines, and event handling.

## Why Google Maps?

1. **Rich Features**: Google Maps provides a comprehensive set of features including:
   - Interactive maps with multiple view types (normal, satellite, terrain, hybrid)
   - Custom markers and icons
   - Polylines and routes
   - Real-time location tracking
   - Street View integration
   - Geocoding and reverse geocoding

2. **User Familiarity**: Users are already familiar with Google Maps interface, making your app more intuitive.

3. **Reliable Data**: Google Maps has extensive, up-to-date geographic data covering the entire world.

4. **Performance**: Optimized rendering and caching ensure smooth performance even with complex maps.

5. **Cross-Platform**: Works seamlessly on both Android and iOS platforms.

## Prerequisites

Before starting, make sure you have:

- Flutter SDK installed (version 3.8.0 or higher)
- Android Studio or VS Code with Flutter extensions
- A Google Cloud Platform account
- Basic knowledge of Dart and Flutter

## Setup Instructions

### 1. Get Google Maps API Key

1. **Create a Google Cloud Project**:
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project or select an existing one

2. **Enable Required APIs**:
   - Navigate to "APIs & Services" > "Library"
   - Enable the following APIs:
     - Maps SDK for Android
     - Maps SDK for iOS
     - Maps JavaScript API (if needed for web)

3. **Create API Key**:
   - Go to "APIs & Services" > "Credentials"
   - Click "Create Credentials" > "API Key"
   - Copy your API key
   - **Important**: Restrict your API key to prevent unauthorized usage:
     - Click on your API key to edit it
     - Under "Application restrictions", select "Android apps" or "iOS apps"
     - Add your app's package name and SHA-1 certificate fingerprint (for Android)
     - Under "API restrictions", restrict to only the Maps APIs you need

### 2. Install the Package

Add the `google_maps_flutter` package to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_maps_flutter: ^2.14.0
```

Then run:

```bash
flutter pub get
```

### 3. Configure Android

1. **Add API Key to AndroidManifest.xml**:
   
   Open `android/app/src/main/AndroidManifest.xml` and add your API key inside the `<application>` tag:

   ```xml
   <manifest xmlns:android="http://schemas.android.com/apk/res/android">
       <application>
           <!-- Add this meta-data tag -->
           <meta-data
               android:name="com.google.android.geo.API_KEY"
               android:value="YOUR_ANDROID_API_KEY_HERE"/>
       </application>
   </manifest>
   ```

2. **Set Minimum SDK Version**:
   
   Ensure your `android/app/build.gradle` has minimum SDK version 21 or higher:

   ```gradle
   android {
       defaultConfig {
           minSdkVersion 21
       }
   }
   ```

3. **Add Internet Permission** (if not already present):
   
   In `AndroidManifest.xml`:
   
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   ```

### 4. Configure iOS

1. **Add API Key to AppDelegate.swift**:
   
   Open `ios/Runner/AppDelegate.swift` and add your API key in the `application` method:

   ```swift
   import UIKit
   import Flutter
   import GoogleMaps

   @UIApplicationMain
   @objc class AppDelegate: FlutterAppDelegate {
     override func application(
       _ application: UIApplication,
       didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
     ) -> Bool {
       GMSServices.provideAPIKey("YOUR_IOS_API_KEY_HERE")
       GeneratedPluginRegistrant.register(with: self)
       return super.application(application, didFinishLaunchingWithOptions: launchOptions)
     }
   }
   ```

2. **Update Podfile** (if needed):
   
   Ensure your `ios/Podfile` has the minimum iOS version:

   ```ruby
   platform :ios, '12.0'
   ```

3. **Install Pods**:
   
   ```bash
   cd ios
   pod install
   cd ..
   ```

## Features Covered

This tutorial includes the following examples:

1. **Basic Google Maps Integration**
   - Setting up Google Maps widget
   - Initial camera position
   - Basic map controls

2. **Customize Map Properties**
   - Changing map types (normal, satellite, terrain, hybrid)
   - Controlling zoom level
   - Adjusting tilt and bearing
   - Real-time property monitoring

3. **Add Map Markers**
   - Adding markers to the map
   - Marker info windows
   - Interactive marker placement
   - Managing multiple markers

4. **Customize Marker Icons**
   - Using custom marker icons
   - Creating icons from assets
   - Creating icons from IconData
   - Different marker styles

5. **Handle Map Events**
   - Tap events
   - Long press events
   - Drag events
   - Camera move events
   - Event statistics tracking

6. **Polylines and Routes**
   - Drawing polylines
   - Creating routes between points
   - Custom polyline styles
   - Dashed patterns
   - Combining markers with polylines

## Running the Project

1. **Clone or download this project**

2. **Add your API keys**:
   - Android: Update `android/app/src/main/AndroidManifest.xml`
   - iOS: Update `ios/Runner/AppDelegate.swift`

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

5. **Navigate through examples**:
   - The app starts with a landing page
   - Tap on any example to see it in action
   - Each example demonstrates specific Google Maps features

## Additional Resources

- [Google Maps Flutter Plugin Documentation](https://pub.dev/packages/google_maps_flutter)
- [Google Maps Platform Documentation](https://developers.google.com/maps/documentation)
- [Flutter Documentation](https://flutter.dev/docs)

## Troubleshooting

### Common Issues

1. **Maps not showing / Blank screen**:
   - Verify your API key is correctly added
   - Check that the Maps SDK APIs are enabled in Google Cloud Console
   - Ensure your API key restrictions allow your app

2. **Build errors on Android**:
   - Make sure `minSdkVersion` is 21 or higher
   - Run `flutter clean` and rebuild

3. **Build errors on iOS**:
   - Run `pod install` in the `ios` directory
   - Ensure minimum iOS version is 12.0 or higher

4. **API key errors**:
   - Verify the API key is correct
   - Check API key restrictions in Google Cloud Console
   - Ensure billing is enabled (Google Maps requires a billing account)

## License

This project is for educational purposes.

