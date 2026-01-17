# 🎬 Movie App – Mobile Development Assignment

A clean and minimal Flutter-based mobile application that displays movies using the **TMDB API**.
The app allows users to browse movies, search, mark favourites, add to watchlist, and view detailed movie information.

---

## 📱 Features Implemented

* Splash Screen → Home Screen flow
* Bottom Navigation with:

  * Movies (Landing Screen)
  * Favourites
  * Watchlist
* Movie listing with:

  * Poster image
  * Movie name
  * Genre/category
  * Search functionality
* Movie Details Screen:

  * Movie banner
  * Name
  * Overview / Description
  * Release date
  * Genre
  * User rating shown as a **Circular Progress Bar**
  * **Play Now** button triggering an in-app notification
* Favourites & Watchlist management (local, per device)
* Loading, Empty, and Error states
* Responsive UI for common phone sizes
* Clean folder structure and readable code
* Material Design (Flutter Material)

---

## 🛠 Tech Stack

* **Framework:** Flutter (Dart)
* **API:** TMDB (The Movie Database)
* **State Management:** Basic Stateful Widgets
* **Storage:** Local (in-memory / extendable to SharedPreferences)
* **UI:** Flutter Material Components

---

## 📂 Folder Structure

```
lib/
 ├── main.dart
 ├── core/
 │   ├── api_service.dart
 │   ├── constants.dart
 │   └── theme.dart
 ├── models/
 │   └── movie.dart
 ├── screens/
 │   ├── splash_screen.dart
 │   ├── home_screen.dart
 │   ├── movies_screen.dart
 │   ├── movie_details_screen.dart
 │   ├── favourites_screen.dart
 │   └── watchlist_screen.dart
 └── widgets/
     ├── movie_card.dart
     └── rating_progress.dart
```

---

## ⚙️ Setup Instructions

### 1️⃣ Prerequisites

Ensure the following are installed:

* **Flutter SDK** (stable)
* **Git**
* **Android Studio** (only required to run locally)

  * Android SDK
  * Emulator or physical Android device

> ℹ️ Android SDK is **not required** if you only want to push code to GitHub or build APK using GitHub Actions.

---

### 2️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/movie-app.git
cd movie-app
```

---

### 3️⃣ Install Dependencies

```bash
flutter pub get
```

---

### 4️⃣ TMDB API Configuration

1. Create an account on **TMDB**
2. Generate an API key
3. Open:

```
lib/core/constants.dart
```

4. Replace with your API key:

```dart
const String tmdbApiKey = "YOUR_TMDB_API_KEY";
```

---

## ▶️ Steps to Run the Assignment Locally

### Option A: Run on Android Emulator / Device

```bash
flutter run
```

Make sure:

* Android SDK is configured
* Emulator or physical device is connected

---

### Option B: Build APK (Optional)

```bash
flutter build apk
```

APK output:

```
build/app/outputs/flutter-apk/app-release.apk
```

---

### Option C: Build APK via GitHub Actions (No Android SDK Needed)

* Push the project to GitHub
* GitHub Actions will automatically build the APK
* Download APK from **Actions → Artifacts**

---

##  Assumptions Made

* No authentication is required, as per assignment rules
* “Unique per user” is interpreted as **unique per device/app install**
* Data persistence is local (can be extended if needed)
* Internet connection is required to fetch movies from TMDB

---

## 📦 Dependencies Used

Key packages:

```yaml
http: ^1.1.0
cached_network_image: ^3.3.0
```

(Default Flutter Material dependencies are also used.)

---

## 🎯 Notes for Evaluators

* Clean, readable, and modular code structure
* Proper state handling (loading, empty, error)
* UI follows Material Design guidelines
* Fully runnable locally or via CI
* Easily extendable for authentication or persistence

