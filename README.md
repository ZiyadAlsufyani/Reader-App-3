# Reader App

This is the Reading App project. It is not only meant for reading but
it has many features including:

- Summarizing books to smaller chunks
- Adding animation to enjoy and enhance UX
- Acheivements system to keep up
- Communities to share thoughts

---

This is the structure we will follow during development

/lib // Main source directory for all Dart code
┣ /core // App-wide shared logic and resources
┃ ┣ /constants // Static values: strings, keys, numbers, etc.
┃ ┣ /exceptions // Custom exceptions used across the app
┃ ┣ /theme // App theming: colors, text styles, themes
┃ ┣ /utils // Reusable utility/helper functions
┃ ┗ /widgets // Shared UI components (e.g. CustomButton, Loader)
┃
┣ /data // Global-level models and services
┃ ┣ /models // Data models shared across features
┃ ┣ /services // API clients, local DB, HTTP wrapper
┃ ┗ /repositories // Central place for data logic (calls API/services)
┃
┣ /features // Each feature/module of the app goes here
┃ ┣ /auth // Example feature: Authentication
┃ ┃ ┣ /data // Data layer for auth (API, repo, local storage)
┃ ┃ ┃ ┣ auth_api.dart // Handles auth network requests
┃ ┃ ┃ ┗ auth_repository.dart // Encapsulates business logic for auth
┃ ┃ ┣ /domain // Business logic, models, and use cases
┃ ┃ ┃ ┣ /models // Domain-specific models (often pure Dart classes)
┃ ┃ ┃ ┗ /usecases // Encapsulated business rules (e.g. SignInUseCase)
┃ ┃ ┣ /presentation // UI layer (screens, widgets, controllers)
┃ ┃ ┃ ┣ /pages // Full UI pages/screens (e.g. LoginPage)
┃ ┃ ┃ ┗ /widgets // Feature-specific reusable widgets
┃ ┃ ┗ auth_bloc.dart // State management logic (BLoC/Cubit/Controller)
┃ ┣ /home // Another feature (e.g. Home screen module)
┃ ┃ ┗ ... // Same structure as /auth applies
┃
┣ /routes // App-level routing setup
┃ ┗ app_router.dart // Central route definitions and navigation logic
┃
┣ main.dart // Entry point of the app, sets up dependencies, themes, etc.

---
