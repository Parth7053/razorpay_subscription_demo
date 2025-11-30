# Feature-First Folder Architecture

This project follows a **Feature-First** folder structure for better scalability, maintainability, and organization.

## 📁 Project Structure

```
lib/
├── core/                       # Core application utilities
│   ├── constants/              # App-wide constants
│   │   └── app_constants.dart
│   ├── di/                     # Dependency Injection
│   │   └── dependency_injection.dart
│   ├── routes/                 # Navigation routes
│   │   └── app_routes.dart
│   ├── services/               # Core services (API, Storage, etc.)
│   │   └── api_service.dart
│   ├── theme/                  # App theming
│   │   └── app_theme.dart
│   └── utils/                  # Utility functions
│       └── validators.dart
│
├── features/                   # Feature modules
│   ├── home/                   # Home feature
│   │   └── presentation/
│   │       ├── controllers/
│   │       │   └── home_controller.dart
│   │       └── pages/
│   │           └── home_page.dart
│   │
│   └── subscription/           # Subscription feature
│       ├── domain/             # Business logic layer
│       │   ├── repositories/
│       │   │   └── subscription_repository.dart
│       │   └── services/
│       │       └── payment_service.dart
│       ├── data/               # Data layer (API, local storage)
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       └── presentation/       # UI layer
│           ├── controllers/
│           │   └── subscription_controller.dart
│           ├── pages/
│           │   └── subscription_page.dart
│           └── widgets/
│
├── shared/                     # Shared across features
│   ├── models/                 # Shared data models
│   │   ├── payment_response.dart
│   │   └── subscription_plan.dart
│   └── widgets/                # Reusable widgets
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       └── loading_widget.dart
│
└── main.dart                   # App entry point
```

## 🎯 Architecture Benefits

### 1. **Feature-First Organization**
- Each feature is self-contained in its own folder
- Easy to locate and modify feature-specific code
- Promotes feature independence

### 2. **Clean Architecture Layers**
Each feature follows Clean Architecture principles:
- **Presentation Layer**: UI components (pages, widgets, controllers)
- **Domain Layer**: Business logic (use cases, repositories interfaces)
- **Data Layer**: Data sources (API, database, repositories implementations)

### 3. **Separation of Concerns**
- **Core**: App-wide utilities, services, and configurations
- **Features**: Domain-specific functionality
- **Shared**: Reusable components across features

## 🚀 Adding a New Feature

To add a new feature (e.g., "profile"):

```
lib/features/profile/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── controllers/
    ├── pages/
    └── widgets/
```

## 📦 State Management

This project uses **GetX** for:
- State management (controllers)
- Dependency injection
- Route management

## 🔧 Core Components

### Routes (`core/routes/app_routes.dart`)
Centralized routing configuration using GetX.

### Theme (`core/theme/app_theme.dart`)
App-wide theme definitions (light & dark modes).

### Constants (`core/constants/app_constants.dart`)
App-wide constants (API keys, URLs, etc.).

### Services (`core/services/`)
Core services like API client, storage, etc.

## 📝 Guidelines

1. **Keep features independent**: Minimize dependencies between features
2. **Use shared folder wisely**: Only for truly reusable components
3. **Follow naming conventions**: Use consistent naming across the project
4. **Organize by feature, not by type**: Group related files together
5. **Apply Clean Architecture**: Separate UI, business logic, and data layers

## 🔗 Dependencies

- **get**: ^4.7.3 - State management and routing
- **cupertino_icons**: ^1.0.8 - iOS-style icons

## 📱 Getting Started

1. Run `flutter pub get` to install dependencies
2. Configure Razorpay key in `core/constants/app_constants.dart`
3. Run the app with `flutter run`

## 🎨 Features

### Current Features:
- ✅ Home - Landing page with navigation
- ✅ Subscription - View and manage subscription plans

### Planned Features:
- ⏳ Payment - Razorpay integration
- ⏳ Profile - User profile management
- ⏳ Authentication - Login/Signup

---

**Happy Coding! 🚀**
