# ProMove Flutter App

ProMove is a Flutter application for browsing movies, viewing movie details, and chatting with an AI assistant. It features state management, API integration, and a clean modular structure.

---

##  Project Structure

```
F:\PROMOVE\LIB
│   app.dart                     // Main app widget and MaterialApp setup
│   core_app_routes.dart         // Defines app navigation routes
│   main.dart                    // Entry point of the Flutter app
│
├───core
│   ├───constants
│   │       api_consts.dart      // Contains API URLs and endpoints
│   │       app_consts.dart      // General app constants and global values
│   │
│   ├───resources
│         app_colors.dart      // Defines app color palette 
│         app_text_styles.dart // Predefined text styles for consistency
│         app_theme.dart       // Manages light/dark themes
│   
│  
│
├───models
│       cast_member.dart         // Model class for a movie cast member
│       crew_member.dart         // Model class for a movie crew member
│       movie.dart               // Main movie data model
│       movie_response.dart      // Model for handling API movie response
│
├───providers
│       chat_provider.dart       // Manages chat feature state and data
│       favorites_provider.dart  // Manages user's favorite movies
│       movie_provider.dart      // Manages movie data fetching and caching
│       theme_provider.dart      // Handles app theme switching (light/dark)
│
├───screens
│       chat_screen.dart         // UI for chat functionality
│       contact_us_screen.dart   // UI for contact or feedback section
│       favorites_screen.dart    // UI showing user's favorite movies
│       home_screen.dart         // Main home screen showing movie list
│       movie_detail_screen.dart // UI for detailed movie information
│
├───services
│       api_service.dart         // Handles API requests (GET/POST)
│       chat_service.dart        // Manages chat backend communication
│
└───widgets
    │   bottom_nav_bar.dart      // Bottom navigation bar widget
    │   cast_list.dart           // Displays a horizontal list of cast members
    │   loading_indicator.dart   // Custom loading spinner widget
    │   movie_card.dart          // Widget to display a movie card
    │
    └───home
            home_categories.dart // Widget for category list on home screen
            home_search_bar.dart // Search bar widget for home screen
            movie_section.dart   // Section widget showing grouped movies



```

---

##  Getting Started

1. **Clone the repository:**

```bash
git clone <your-repo-url>
cd proMove
```

2. **Install dependencies:**

```bash
flutter pub get
```

3. **Run the app:**

```bash
flutter run
```

---

##  Features

* Browse popular movies
* Movie detail pages with cast and crew
* Favorite movies
* AI Chat feature
* Light/Dark theme support
* Clean modular architecture

---

## 🛠️ Technologies

* Flutter & Dart
* Provider for state management
* REST API integration
* Shared Preferences for local storage

---

##  Notes

* All core constants, colors, and theme data are located in `lib/core`.
* Models define the structure of API data.
* Providers handle state management.
* Screens contain all page layouts.
* Services handle API and chat logic.
* Widgets are reusable UI components.
