# Virtual Assistant - Architecture Documentation

## Project Structure

This Flutter application follows **Clean Architecture** principles with a **feature-first** organization pattern, optimized for communication with a GO backend.

## Architecture Layers

### 1. Presentation Layer
- **Location**: `features/*/presentation/`
- **Responsibility**: UI components, screens, and state management
- **Dependencies**: Can depend on Domain layer only
- **Components**:
  - `screens/`: Full-page widgets
  - `widgets/`: Feature-specific reusable components
  - `providers/`: State management (Riverpod, Bloc, etc.)

### 2. Domain Layer
- **Location**: `features/*/domain/`
- **Responsibility**: Business logic and entities
- **Dependencies**: No dependencies on other layers (pure Dart)
- **Components**:
  - `entities/`: Business objects without JSON serialization
  - `repositories/`: Abstract repository interfaces
  - `usecases/`: Single-responsibility business operations

### 3. Data Layer
- **Location**: `features/*/data/`
- **Responsibility**: Data fetching, caching, and persistence
- **Dependencies**: Implements Domain layer contracts
- **Components**:
  - `models/`: JSON serializable data models
  - `datasources/`: API clients and local storage
  - `repositories/`: Repository implementations

## Core Components

### Network Layer
- **ApiClient** (`core/network/api_client.dart`): HTTP client wrapper
- **ApiResponse** (`core/network/api_response.dart`): Generic response wrapper
- Handles authentication tokens, error responses, and timeouts

### Error Handling
- **Exceptions** (`core/errors/exceptions.dart`): For Data layer
- **Failures** (`core/errors/failures.dart`): For Domain/Presentation layers
- Separates technical errors from business errors

### Constants
- **ApiConstants**: Backend endpoints and configuration
- **StorageConstants**: Local storage keys
- **AppConstants**: Application-wide constants

## GO Backend Integration

### API Communication Flow
```
UI Widget → Provider/Bloc → UseCase → Repository Interface
                                           ↓
                                    Repository Impl
                                           ↓
                                    Remote DataSource
                                           ↓
                                       ApiClient
                                           ↓
                                      GO Backend
```

### Authentication
1. Login/Register returns JWT tokens from GO backend
2. Tokens stored securely via `AuthLocalDataSource`
3. `ApiClient` automatically includes tokens in headers
4. Token refresh handled by interceptors

### Response Format
Expected GO backend JSON structure:
```json
{
  "success": true,
  "message": "Operation successful",
  "data": { ... },
  "errors": { ... }
}
```

## Testing Strategy

### Unit Tests
- Test use cases with mocked repositories
- Test repositories with mocked data sources
- Test models for JSON serialization

### Widget Tests
- Test individual widgets
- Test screens with mocked providers

### Integration Tests
- Test complete features end-to-end
- Test API communication with mock server

## Recommended Packages

Add these to `pubspec.yaml`:

```yaml
dependencies:
  # State Management
  flutter_riverpod: ^2.4.0  # or flutter_bloc: ^8.1.0

  # Networking
  http: ^1.1.0  # Already using built-in http
  # dio: ^5.4.0  # Alternative with more features

  # Local Storage
  shared_preferences: ^2.2.0
  flutter_secure_storage: ^9.0.0

  # Routing
  go_router: ^13.0.0

  # Code Generation
  json_annotation: ^4.8.0
  freezed_annotation: ^2.4.0

  # Utilities
  intl: ^0.18.0  # Internationalization
  logger: ^2.0.0  # Logging

dev_dependencies:
  # Code Generation
  build_runner: ^2.4.0
  json_serializable: ^6.7.0
  freezed: ^2.4.0

  # Testing
  mockito: ^5.4.0
  mocktail: ^1.0.0
```

## Development Workflow

1. **Create Feature**: Add new folder in `features/`
2. **Define Entities**: Create business objects in `domain/entities/`
3. **Define Repository**: Create interface in `domain/repositories/`
4. **Create Use Cases**: Add business logic in `domain/usecases/`
5. **Implement Data Layer**:
   - Create models in `data/models/`
   - Implement data sources in `data/datasources/`
   - Implement repository in `data/repositories/`
6. **Build UI**: Create screens and widgets in `presentation/`
7. **Add Tests**: Write tests for each layer

## Best Practices

1. **Separation of Concerns**: Keep layers independent
2. **Dependency Rule**: Dependencies point inward (Presentation → Domain ← Data)
3. **Single Responsibility**: Each class has one job
4. **Dependency Injection**: Pass dependencies through constructors
5. **Error Handling**: Use Either<Failure, Success> pattern or similar
6. **Naming Conventions**:
   - Entities: `User`, `Post`
   - Models: `UserModel`, `PostModel`
   - Repositories: `AuthRepository`, `AuthRepositoryImpl`
   - Use Cases: `LoginUseCase`, `GetUserUseCase`

## Environment Configuration

Run with different environments:
```bash
# Development
flutter run

# Staging
flutter run --dart-define=ENV=staging

# Production
flutter run --dart-define=ENV=production --dart-define=API_BASE_URL=https://api.production.com
```

## Next Steps

1. Implement your first feature (authentication is scaffolded)
2. Add state management package (Riverpod or Bloc)
3. Add routing package (go_router)
4. Implement actual screens with real UI
5. Add comprehensive error handling
6. Write tests
7. Set up CI/CD pipeline

For questions or issues, refer to the main README.md or project documentation.
