# Flutter Prime Detector

A Flutter application that demonstrates clean architecture, state management, and API integration. The app continuously fetches random numbers from an API and displays a notification screen when a prime number is detected.

## Features

- **Real-time Clock Display**: Live updating time and date with week number calculation
- **Prime Number Detection**: Automatically fetches random numbers every 10 seconds and detects prime numbers
- **Smart Notifications**: Displays a dedicated notification screen when a prime number is found
- **Time Tracking**: Calculates and displays the elapsed time since the last prime number was detected
- **Local Persistence**: Saves the last prime detection time using SharedPreferences
- **Clean Architecture**: Implements repository pattern with separation of concerns

## Technical Stack

- **Framework**: Flutter (Dart)
- **State Management**: GetX
- **HTTP Client**: Dio with PrettyDioLogger for debugging
- **Local Storage**: SharedPreferences
- **Architecture**: Repository pattern with service layer
- **Routing**: GetX navigation

## Architecture

The project follows clean architecture principles with:
- **Controllers**: Business logic and state management
- **Repositories**: Data layer abstraction
- **Services**: API communication and local storage
- **Views**: UI components using GetView
- **Utils**: Helper functions for formatting and calculations

## Code Practices Demonstrated

- Dependency injection using GetX
- Reactive state management with observables
- Proper error handling and async operations
- Timer management and resource cleanup
- Modular code organization
- Type-safe routing with GetX
