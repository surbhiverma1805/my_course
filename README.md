# my_course

## Table of Contents

- [Overview](#overview)
- [Project Architecture](#project-architecture)
- [Features](#features)
- [Project Configuration](#project-configuration)
- [Requirements](#requirements)
- [Build & Run](#build--run)
- [Flutter Doctor Log](#flutter-doctor-log)
- [Local data setup](#node json-server setup)

---

## 📖 Overview

**My Course** is a Flutter-based application for managing courses either online or offline and also
having sysnc option. It is a modular architecture using the **BLoC** pattern.

---

## 🏗️ Project Architecture

This project follows the **BLoC architecture** pattern.

```

|- lib/
|  |- app_routes/
|  |- core/
|  |  |- constants/
|  |  |- errors/
|  |  |- extensions/
|  |  |- network/
|  |- data/
|  |  |- local_db/
|  |  |- models/
|  |  |  |- course/
|  |  |- repository/
|  |  |  |- services/
|  |- exports/
|  |- presentation/
|  |  |- blocs/
|  |  |- views/
|  |  |  |- course/
|  |  |- widgets/
|- test/
```

---

## ✨ Features

### 🔐 Courses

- Course List Screen
- Add Course
- Edit Course
- Delete Course
- Sync Courses

---

## ⚙️ Project Configuration

```yaml
   name: my_course
   description: "My Course Applications"
   publish_to: 'none'

   version: 1.0.0+1

   environment:
     sdk: ^3.9.2

   dependencies:
     flutter:
       sdk: flutter

     cupertino_icons: ^1.0.8
     flutter_bloc: ^9.1.1
     equatable: ^2.0.7
     google_fonts: ^6.3.2
     http: ^1.6.0
     modal_progress_hud_nsn: ^0.5.1
     loading_animation_widget: ^1.3.0
     sqflite: ^2.4.2
     path: ^1.9.1
     connectivity_plus: ^7.0.0
     confetti: ^0.8.0

   dev_dependencies:
     flutter_test:
       sdk: flutter

     flutter_lints: ^5.0.0

   flutter:

     uses-material-design: true
```

---

## 📋 Requirements

- Flutter SDK (>= 3.35.0)
- Android Studio or VS Code
- Git

---

## 🚀 Build & Run

### Build APK (Default)

```bash
flutter build apk
```

### Run App

```bash
flutter run
```

---

## 🛠 Flutter Doctor Log

<details>
<summary>Click to expand</summary>

```
flutter doctor -v
[✓] Flutter (Channel stable, 3.35.3, on macOS 14.5 23F79 darwin-arm64, locale en-IN) [15.6s]
• Flutter version 3.35.3 on channel stable at /Users/surbhiverma/development/flutter
• Upstream repository https://github.com/flutter/flutter.git
• Framework revision a402d9a437 (3 months ago), 2025-09-03 14:54:31 -0700
• Engine revision ddf47dd3ff
• Dart version 3.9.2
• DevTools version 2.48.0
• Feature flags: enable-web, enable-linux-desktop, enable-macos-desktop, enable-windows-desktop, enable-android, enable-ios, cli-animations,
enable-lldb-debugging

[✓] Android toolchain - develop for Android devices (Android SDK version 35.0.0) [18.5s]
• Android SDK at /Users/surbhiverma/Library/Android/sdk
• Emulator version 36.1.9.0 (build_id 13823996) (CL:N/A)
• Platform android-36, build-tools 35.0.0
• Java binary at: /Users/surbhiverma/Library/Java/JavaVirtualMachines/corretto-17.0.14/Contents/Home/bin/java
This JDK is specified in your Flutter configuration.
To change the current JDK, run: `flutter config --jdk-dir="path/to/jdk"`.
• Java version OpenJDK Runtime Environment Corretto-17.0.14.7.1 (build 17.0.14+7-LTS)
• All Android licenses accepted.

[✓] Xcode - develop for iOS and macOS (Xcode 16.2) [17.8s]
• Xcode at /Applications/Xcode.app/Contents/Developer
• Build 16C5032a
• CocoaPods version 1.16.2

[✓] Chrome - develop for the web [21ms]
• Chrome at /Applications/Google Chrome.app/Contents/MacOS/Google Chrome

[✓] Android Studio (version 2024.2) [20ms]
• Android Studio at /Applications/Android Studio.app/Contents
• Flutter plugin can be installed from:
🔨 https://plugins.jetbrains.com/plugin/9212-flutter
• Dart plugin can be installed from:
🔨 https://plugins.jetbrains.com/plugin/6351-dart
• Java version OpenJDK Runtime Environment (build 21.0.4+-12422083-b607.1)

[✓] Android Studio (version 2022.3) [17ms]
• Android Studio at /Users/surbhiverma/Applications/Android Studio.app/Contents
• Flutter plugin can be installed from:
🔨 https://plugins.jetbrains.com/plugin/9212-flutter
• Dart plugin can be installed from:
🔨 https://plugins.jetbrains.com/plugin/6351-dart
• Java version OpenJDK Runtime Environment (build 17.0.6+0-17.0.6b829.9-10027231)

[✓] VS Code (version 1.96.2) [17ms]
• VS Code at /Users/surbhiverma/development/Visual Studio Code.app/Contents
• Flutter extension version 3.122.0

[✓] Connected device (3 available) [7.3s]
• sdk gphone64 arm64 (mobile) • emulator-5554 • android-arm64  • Android 15 (API 35) (emulator)
• macOS (desktop)             • macos         • darwin-arm64   • macOS 14.5 23F79 darwin-arm64
• Chrome (web)                • chrome        • web-javascript • Google Chrome 142.0.7444.176

[✓] Network resources [1,362ms]
• All expected network resources are available.

• No issues found!

  
## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

```

</details>

## 🛠 Local database setup - node json-server setup

```

- In your system for testing local with json server you need to create 3 files in mock-api named folder you cna create folder as per your need:
  1) db.json : Contain database.
  2) server.js = Contains all the server related method
  3) routes.json = It contains routes all apis.
  
- Open terminal and then install node in mock-api folder
  npm install -g json-server
  # you can check node version with : 
  "node -v"
- Install the latest stable version
  npm install json-server@0.17.3 --save

- Verify it installed correctly:
  "npm ls json-server"
  You should see something like:
  json-server@0.17.3

- Test Node can resolve it:
  "node -p "require.resolve('json-server')""
  Expected output:
  /Users/surbhiverma/development/mock-api/node_modules/json-server/lib/server/index.js

- Finally, run your custom server:
  "node server.js"
  Custom JSON Server running on port 3000
  
```