# Mindful Sessions

Mindful Sessions is a Flutter-based meditation and ambience application that allows users to play guided sessions, listen to calming audio, and record reflections after each session.

The application provides a clean meditation experience with a full player screen, a mini player for background playback, and a reflection journal system.

---

# Features

* Browse meditation ambience sessions
* Full screen session player
* Mini player for background playback
* Reflection journal after completing sessions
* Local persistence for journal entries
* Audio playback with play, pause, and seek controls

---

# Tech Stack

* Flutter
* Dart
* SQLite
* Provider state management

---

# Packages Used

### provider

Used for state management. It allows the UI to reactively update when session or audio states change.

### just_audio

Handles audio playback including play, pause, and seek functionality.

### sqflite

Used for local database storage to persist journal entries and session data.

### path

Helps build file system paths required by the SQLite database.

### intl

Used for formatting durations and timestamps.

### flutter_launcher_icons

Used to generate the application launcher icon for Android.

---

# Project Architecture

The application follows a layered architecture to keep logic separated and maintainable.

```
UI → Providers → Models → Database
```

### UI Layer

Responsible for rendering screens and widgets.

Examples:

* Home Screen
* Ambience Details Screen
* Session Player Screen
* Reflection Screen
* Mini Player Widget

### Provider Layer (State Management)

Manages application state and business logic.

Examples:

* AudioProvider
* SessionProvider
* AmbienceProvider
* MenuIndexProvider

Providers notify the UI whenever the state changes.

### Model Layer

Defines the structure of application data.

Example:

* SessionModel
* JournalEntryModel

### Database Layer

Handles local data persistence using SQLite.

Stores:

* Journal entries
* Session state

---

# Folder Structure

```
lib
│
├── helpers
│   └── time_formatter.dart
│
├── models
│   └── session_model.dart
│
├── providers
│   ├── ambience_provider.dart
│   ├── audio_provider.dart
│   ├── session_provider.dart
│   └── menu_index_provider.dart
│
├── screens
│   ├── home_screen.dart
│   ├── ambience_details_screen.dart
│   ├── session_player_screen.dart
│   └── reflection_screen.dart
│
├── widgets
│   ├── mini_player.dart
│   ├── tag_chips.dart
│   └── show_modal.dart
│
└── main.dart
```

---

# Data Flow

The application follows this data flow:

```
Repository / Database
        ↓
Provider (State Management)
        ↓
UI Widgets
```

Example flow for starting a session:

1. User selects an ambience session.
2. AmbienceProvider stores the selected ambience.
3. SessionProvider starts a new session.
4. AudioProvider loads and plays the audio.
5. MiniPlayer and SessionPlayerScreen update automatically.

---

# How to Run the Project

### 1. Clone the repository

```
git clone <repository-url>
```

### 2. Navigate to the project folder

```
cd mindful_sessions
```

### 3. Install dependencies

```
flutter pub get
```

### 4. Run the application

```
flutter run
```

---

# Build APK

To generate a release APK:

```
flutter build apk --release
```

For a smaller APK:

```
flutter build apk --split-per-abi
```

The APK files will be generated in:

```
build/app/outputs/flutter-apk/
```

---

# Assets

The application includes the following assets:

```
assets/images
assets/audio
assets/data
```

These contain background images, meditation audio, and static data.

---

# Deliverables

This project submission includes:

* GitHub Repository
* Android APK
* README documentation
* Screen recording demonstration (30–60 seconds)

---

# Author

Developed as part of a Flutter development assignment.
