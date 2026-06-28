# Health Tracking and Nutrition App

A comprehensive Flutter mobile application for health monitoring and nutrition management, featuring user authentication, exercise tracking, water consumption monitoring, and calorie management.

## Features

- **User Authentication**: Sign up, login, and forgot password functionality with Firebase Auth
- **Onboarding**: Smooth onboarding experience for new users
- **Home Dashboard**: Central hub displaying user health data and recommendations
- **Exercise Tracking**: Egzersiz module for workout and exercise management
- **Water Consumption**: Su Tüketim Takibi for tracking daily water intake
- **Calorie Management**: Kalori & Beslenme tracking for nutrition monitoring

## Architecture

This project follows a clean architecture approach with:
- **BLoC/Cubit** for state management
- **Firebase** backend (Authentication, Firestore, Messaging)
- **Hive & SharedPreferences** for local data persistence
- **GetIt** for dependency injection

## Dependencies

- `flutter_bloc` - State management
- `go_router` - Navigation
- `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_messaging` - Firebase services
- `google_sign_in` - Google authentication
- `fl_chart` - Charts and data visualization
- `hive_flutter` - Local database
- `shared_preferences` - Key-value storage
- `get_it` - Dependency injection
- `fluttertoast` - Toast notifications
- `shimmer` - Loading animations
- `persistent_bottom_nav_bar` - Navigation bar
- `smooth_page_indicator` - Page indicators

 