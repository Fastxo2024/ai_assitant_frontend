# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter mobile application for an AI-powered Virtual Assistant platform. It serves as a personal knowledge hub where users can organize knowledge, manage projects, study efficiently, and handle daily tasks through natural language interaction. The app communicates with a GO backend API and supports web and iOS platforms.

Key capabilities:
- Project-based organization (intelligent folders for documents, conversations, tasks)
- Document intelligence (PDF, Word, spreadsheets, images with OCR)
- Conversational AI with contextual memory per project
- Study tools (practice questions, flashcards, spaced repetition)
- Tasks & reminders with push notifications
- Multilingual support

## Architecture

This Flutter app follows **Clean Architecture** with a **feature-first** structure, optimized for GO backend communication.

### Three-Layer Architecture

**Domain Layer** (`features/*/domain/`)
- Pure Dart business logic with no external dependencies
- `entities/`: Business objects without JSON serialization
- `repositories/`: Abstract interfaces defining contracts
- `usecases/`: Single-responsibility business operations

**Data Layer** (`features/*/data/`)
- Implements domain contracts
- `models/`: JSON-serializable models (extend entities)
- `datasources/`: API clients (remote) and local storage (local)
- `repositories/`: Concrete repository implementations

**Presentation Layer** (`features/*/presentation/`)
- Depends only on Domain layer
- `screens/`: Full-page widgets
- `widgets/`: Feature-specific UI components
- `providers/`: State management (to be implemented with Riverpod or Bloc)

**Dependency Rule**: Presentation → Domain ← Data (dependencies point inward)

### Core Infrastructure

**Network Layer** (`core/network/`)
- `ApiClient`: HTTP wrapper with JWT token management, request/response handling
- `ApiResponse<T>`: Generic wrapper matching GO backend response format
- Expected backend response structure:
  ```json
  {
    "success": true,
    "message": "Operation successful",
    "data": { ... },
    "errors": { ... }
  }
  ```

**Error Handling** (`core/errors/`)
- `exceptions.dart`: For Data layer (ServerException, NetworkException, AuthenticationException, etc.)
- `failures.dart`: For Domain/Presentation layers (ServerFailure, NetworkFailure, etc.)
- Pattern: Exceptions are caught in repositories and converted to Failures

**Configuration** (`core/`)
- `constants/`: API endpoints, storage keys, app-wide constants
- `config/`: Environment configuration (dev/staging/production)
- `theme/`: Centralized theme, colors, typography

### Authentication Flow Example

The `features/authentication/` directory is fully scaffolded as a reference:

1. UI triggers login via Provider/Bloc
2. Provider calls `LoginUseCase` (domain)
3. UseCase calls `AuthRepository` interface (domain)
4. `AuthRepositoryImpl` (data) orchestrates:
   - `AuthRemoteDataSource` → API call via `ApiClient`
   - `AuthLocalDataSource` → Token caching
5. Response flows back up the chain

## Common Commands

### Development
```bash
# Install dependencies
flutter pub get

# Run app in development
flutter run

# Run with environment variables
flutter run --dart-define=ENV=staging
flutter run --dart-define=ENV=production --dart-define=API_BASE_URL=https://api.example.com

# Hot reload during development: press 'r' in terminal or save files in IDE
```

### Code Quality
```bash
# Analyze code for issues
flutter analyze

# Run with strict analysis (no info messages)
flutter analyze --no-fatal-infos

# Check for outdated packages
flutter pub outdated

# Upgrade packages
flutter pub upgrade
```

### Testing
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/authentication/domain/usecases/login_usecase_test.dart

# Run tests with coverage
flutter test --coverage

# Run widget tests only
flutter test test/ --name="widget"
```

### Building
```bash
# Build for iOS
flutter build ios

# Build for web
flutter build web

# Clean build artifacts
flutter clean
```

## Important Configuration Points

### Backend URL Configuration
Update `lib/core/constants/api_constants.dart` to set the GO backend base URL:
```dart
static const String baseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8080/api/v1',
);
```

### Adding New API Endpoints
Add endpoint constants in `lib/core/constants/api_constants.dart`:
```dart
static const String newEndpoint = '/resource/action';
```

### Token Management
The `ApiClient` automatically includes JWT tokens in request headers once set:
```dart
apiClient.setToken(accessToken);  // After login
apiClient.clearToken();           // On logout
```

## Development Workflow for New Features

1. Create feature directory: `lib/features/feature_name/`
2. Define entities in `domain/entities/` (pure Dart classes)
3. Define repository interface in `domain/repositories/`
4. Create use cases in `domain/usecases/` (one class per operation)
5. Implement models in `data/models/` (with `fromJson`/`toJson`)
6. Implement data sources in `data/datasources/` (remote and local)
7. Implement repository in `data/repositories/`
8. Build UI in `presentation/` (screens, widgets, providers)
9. Write tests for each layer

## Naming Conventions

- Entities: `User`, `Project`, `Task`
- Models: `UserModel`, `ProjectModel`, `TaskModel`
- Repositories: `UserRepository` (interface), `UserRepositoryImpl` (implementation)
- Use Cases: `LoginUseCase`, `GetUserProjectsUseCase`, `CreateTaskUseCase`
- Data Sources: `AuthRemoteDataSource`, `AuthLocalDataSource`

## UI/UX Guidelines

**Design Principles**
- **Minimalist Design**: Keep interfaces clean and focused. Avoid visual clutter, excessive decorations, or unnecessary UI elements. Prioritize content and functionality over aesthetics.
- **Whitespace**: Use generous spacing between elements for breathing room
- **Typography**: Rely on typography hierarchy (defined in `core/theme/text_styles.dart`) rather than heavy UI chrome
- **Color**: Use the defined color palette (`core/theme/colors.dart`) sparingly and purposefully

**Responsive Design Requirements**
All screens and components MUST be responsive across:
- **Web**: Desktop browsers (1920x1080 down to 1024x768)
- **iOS**: iPhones (all sizes) and iPads
- **Android**: Phones (all sizes) and tablets

**Implementation Guidelines**
- Use `LayoutBuilder` or `MediaQuery` to adapt layouts based on screen size
- Implement breakpoints for different form factors:
  - Mobile: < 600px width
  - Tablet: 600px - 1024px width
  - Desktop: > 1024px width
- Use `Flexible`, `Expanded`, and `FractionallySizedBox` for dynamic sizing
- Test on multiple screen sizes during development
- Avoid hardcoded pixel values; use responsive units or percentages
- Consider both portrait and landscape orientations
- Use platform-specific widgets where appropriate (`Cupertino` for iOS, `Material` for Android/Web)

**Shared Widgets**
Reusable responsive components belong in `lib/shared/widgets/` and should handle their own responsive behavior internally.

## State Management (To Be Implemented)

The architecture supports either:
- **Riverpod** (recommended): `flutter pub add flutter_riverpod`
- **Bloc**: `flutter pub add flutter_bloc`

Providers/Blocs should live in `features/*/presentation/providers/`.

## Testing Strategy

- **Unit Tests**: Test use cases with mocked repositories, test repositories with mocked data sources
- **Widget Tests**: Test UI components with mocked providers
- **Integration Tests**: Test complete flows with mock API server
- Mock models should match the JSON structure expected from the GO backend

## Project Context

This is Phase 1 of the Virtual Assistant platform, focusing on:
- User authentication
- Project creation and management
- File uploads and document processing
- Conversational AI with project-scoped memory
- Task and reminder management
- Web and iOS support

Future phases will add learning tools (flashcards, practice exams) and external integrations.

## Additional Documentation

- `README.md`: Product overview and high-level architecture
- `README_ARCHITECTURE.md`: Detailed architecture documentation with best practices and recommended packages
