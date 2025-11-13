# Tambal Online

A Flutter fullstack multi-user application for emergency and scheduled tire repair services.

## Project Overview

Tambal Online is a comprehensive platform that connects customers needing tire repair services with nearby vendors. The application features three distinct user roles (Customer, Vendor, and Admin) with tailored functionality for each.

## Features

### Customer App (Mobile)
- Interactive map showing nearby online vendors
- Emergency service request button
- Service selection and booking confirmation
- Booking history with status tracking

### Vendor App (Mobile)
- Vendor onboarding and profile management
- Online/Offline status toggle
- Real-time service request notifications
- Request acceptance/rejection workflow
- Service completion tracking

### Admin Panel (Web)
- User and vendor management
- Service request monitoring
- Analytics dashboard
- Data export capabilities

## Technology Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Firestore, Authentication, Cloud Functions, Storage)
- **State Management**: Riverpod
- **Location Services**: maps_flutter, geolocator, geoflutterfire
- **Push Notifications**: Firebase Cloud Messaging

## Design Guidelines

- **Primary Color**: Bright Blue (#40A8E3)
- **Secondary Color**: Dark Purple (#5E4CDE)
- **Background Color**: Clean White (#FFFFFF)
- **Style**: Minimalist, modern with rounded corners (8dp to 12dp)
- **Typography**: Clear sans-serif (Inter/Poppins)

## Getting Started

### Prerequisites
- Flutter SDK
- Firebase account
- Android Studio or VS Code with Flutter extensions

### Installation
1. Clone the repository
2. Run `flutter pub get`
3. Set up Firebase configuration
4. Run the application with `flutter run`

## Project Structure

```
lib/
├── constants/
│   ├── colors.dart
│   └── services.dart
├── models/
│   ├── user.dart
│   ├── vendor.dart
│   ├── service.dart
│   └── service_request.dart
├── providers/
│   └── auth_provider.dart
├── screens/
│   ├── customer/
│   │   └── customer_home_screen.dart
│   ├── vendor/
│   │   └── vendor_home_screen.dart
│   └── admin/
│       └── admin_home_screen.dart
├── services/
│   └── firebase_service.dart
└── main.dart
```

## Documentation

- [Project Plan](PROJECT_PLAN.md)
- [Firebase Rules](FIREBASE_RULES.md)
- [Cloud Functions](CLOUD_FUNCTIONS.md)
- [Testing Strategy](TESTING_STRATEGY.md)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter team for the amazing framework
- Firebase for the backend services
- All contributors to the open-source packages used in this project