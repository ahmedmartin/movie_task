# Flutter clean architecture - movies app

## #1 How to set up and run the app

<span dir="rtl" align="right">
this project use flutter version 3.24.3
</span>

## #2 Architecture overview

<span dir="rtl" align="right">
Architecture & Technologies Used

This project follows Clean Architecture principles to ensure scalability, maintainability, and separation of concerns.

Storage
 Local Database — Hive

This project uses Hive as a local storage solution.

Why Hive?

-Lightweight and fast

-No native dependencies

-Pure Dart implementation

-Great for storing objects

-Simple and easy to use

-Works perfectly with Flutter

Image Caching
 Cached Network Images

The app uses cached_network_image to efficiently load and cache images from the network.

Benefits:

-Automatically caches images

-Reduces network usage

-Improves performance

-Provides loading and error placeholders

-Smooth user experience

Dependency Injection
 GetIt

The project uses get_it as a Dependency Injection (DI) container.

Why GetIt?

-Lightweight service locator

-Easy to register and retrieve dependencies

-Works well with Clean Architecture

-Improves testability

-Decouples layers of the application

State Management
 BLoC (it's preferred from your side)

The application uses the BLoC pattern for state management.

Why BLoC?

-Clear separation between UI and business logic

-Predictable state transitions

-Scalable for large applications

-Works perfectly with Clean Architecture

-Highly testable

-Recommended for production-level apps
</span>

## #3 security

<span dir="rtl" align="right">
This project uses a .env file to store sensitive configuration such as API keys and base URLs instead of hardcoding them directly into the source code.

Why Use .env?

Prevents exposing API keys in the source code

Keeps sensitive values out of version control

Makes environment configuration cleaner and easier to manage

Allows different environments (development, production)

While using a .env file helps prevent accidental exposure of sensitive data in version control, it does not fully secure API keys in client-side applications.

Since this is a Flutter mobile application, API keys and configuration values can still be extracted from the compiled app (APK/IPA) through reverse engineering.

For true security:

Sensitive logic and API keys should live on a secure backend server, not inside the client application.
</span>
<br/>
<br/>






