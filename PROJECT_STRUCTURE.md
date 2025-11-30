# Razorpay Subscription Demo - Project Structure

## 📋 Quick Reference

### Current File Structure
```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # API keys, routes, app config
│   ├── di/
│   │   └── dependency_injection.dart   # GetX dependency injection setup
│   ├── routes/
│   │   └── app_routes.dart             # Navigation configuration
│   ├── services/
│   │   └── api_service.dart            # HTTP client service
│   ├── theme/
│   │   └── app_theme.dart              # Light & dark themes
│   ├── utils/
│   │   └── validators.dart             # Form validation utilities
│   └── core_exports.dart               # Barrel file for core exports
│
├── features/
│   ├── home/
│   │   └── presentation/
│   │       ├── controllers/
│   │       │   └── home_controller.dart
│   │       └── pages/
│   │           └── home_page.dart
│   │
│   └── subscription/
│       ├── domain/
│       │   ├── repositories/
│       │   │   └── subscription_repository.dart
│       │   └── services/
│       │       └── payment_service.dart
│       └── presentation/
│           ├── controllers/
│           │   └── subscription_controller.dart
│           └── pages/
│               └── subscription_page.dart
│
├── shared/
│   ├── models/
│   │   ├── payment_response.dart       # Payment data model
│   │   └── subscription_plan.dart      # Subscription plan model
│   ├── widgets/
│   │   ├── custom_button.dart          # Reusable button widget
│   │   ├── custom_text_field.dart      # Reusable text field
│   │   ├── loading_widget.dart         # Loading indicator
│   │   └── widgets_exports.dart        # Barrel file
│   └── shared_exports.dart             # Barrel file for models
│
└── main.dart                           # App entry point

ARCHITECTURE.md                         # Detailed architecture documentation
```

## 🎯 Key Files to Configure

### 1. `lib/core/constants/app_constants.dart`
```dart
static const String razorpayKey = 'YOUR_RAZORPAY_KEY_HERE'; // ⚠️ Update this
```

### 2. `pubspec.yaml`
Current dependencies:
- `get: ^4.7.3` - State management
- `cupertino_icons: ^1.0.8` - Icons

To add Razorpay, run:
```bash
flutter pub add razorpay_flutter
```

## 🔄 Data Flow

```
User Interaction
      ↓
  Page (UI)
      ↓
  Controller (Business Logic)
      ↓
  Service/Repository (Data)
      ↓
  API/Database
```

## 🧩 Component Responsibilities

### Core
- **Constants**: App-wide configuration
- **DI**: Service initialization
- **Routes**: Navigation setup
- **Services**: Shared business services
- **Theme**: UI styling
- **Utils**: Helper functions

### Features
Each feature is self-contained with:
- **Domain**: Business rules & interfaces
- **Data**: API calls & data persistence
- **Presentation**: UI components & state

### Shared
- **Models**: Data structures used across features
- **Widgets**: Reusable UI components

## 📱 Screen Navigation

```
HomePage (/)
    ↓
SubscriptionPage (/subscription)
    ↓
[Payment Flow - To be implemented]
```

## 🚀 Next Steps

1. **Add Razorpay Integration**
   - Install `razorpay_flutter` package
   - Implement payment flow in `payment_service.dart`
   - Create order on backend
   - Handle payment callbacks

2. **Add Authentication**
   - Create `features/auth/` folder
   - Implement login/signup
   - Add token management

3. **Add Profile Feature**
   - Create `features/profile/` folder
   - User profile management
   - Subscription history

4. **Add API Integration**
   - Implement `api_service.dart` methods
   - Add error handling
   - Add loading states

## 📝 Code Examples

### Creating a New Feature
```dart
lib/features/your_feature/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── controllers/
    ├── pages/
    └── widgets/
```

### Adding a New Route
```dart
// In lib/core/routes/app_routes.dart
static const String yourRoute = '/your-route';

GetPage(
  name: yourRoute,
  page: () => YourPage(),
),
```

### Creating a Controller
```dart
import 'package:get/get.dart';

class YourController extends GetxController {
  final RxBool isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    // Initialize
  }
  
  void yourMethod() {
    // Business logic
  }
}
```

## ✅ Verification Checklist

- [x] Feature-first folder structure implemented
- [x] Core utilities created (theme, routes, constants)
- [x] Shared components created (models, widgets)
- [x] Home feature implemented
- [x] Subscription feature scaffolded
- [x] GetX state management configured
- [x] No compilation errors
- [ ] Razorpay integration (pending)
- [ ] API integration (pending)
- [ ] Authentication (pending)

---

Generated on November 27, 2025
