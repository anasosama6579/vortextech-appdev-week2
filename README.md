# VortexTech App Dev — Week 2

A Flutter to-do list app built with **Clean Architecture**, **Cubit** state management, and **local persistence**. Users can add tasks, mark them complete, and delete them — with all data saved on the device.

## Features

- Add tasks via text field and **Add** button (or press Enter)
- Mark tasks complete with a checkbox (strikethrough styling)
- Delete tasks with the delete icon or swipe left
- Tasks persist locally across app restarts
- Material 3 UI with a custom blue theme (`#0871EF`)

## Tech Stack

| Package | Purpose |
|---------|---------|
| [flutter_bloc](https://pub.dev/packages/flutter_bloc) | Cubit state management |
| [shared_preferences](https://pub.dev/packages/shared_preferences) | Local JSON storage |
| [uuid](https://pub.dev/packages/uuid) | Unique task IDs |

## Architecture

The app follows **Clean Architecture** with feature-based folders:

```
lib/
├── main.dart
├── core/
│   ├── di/
│   │   └── app_dependencies.dart      # Dependency injection
│   ├── routing/
│   │   ├── routes.dart                # Route name constants
│   │   └── app_router.dart            # Named route generation
│   └── theming/
│       ├── app_colors.dart            # Brand & semantic colors
│       ├── app_styles.dart            # Typography & text styles
│       └── app_theme.dart             # ThemeData configuration
└── features/
    └── todos/
        ├── domain/                    # Business logic (inner layer)
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        ├── data/                      # Data sources & repository impl
        │   ├── models/
        │   ├── datasources/
        │   └── repositories/
        └── presentation/              # UI & state
            ├── cubit/
            ├── pages/
            └── widgets/
```

### Data flow

```
UI (TodoPage)
  → TodoCubit
    → Use Cases
      → TodoRepository (interface)
        → TodoRepositoryImpl
          → TodoLocalDataSource
            → SharedPreferences
```

### Layers

| Layer | Responsibility |
|-------|----------------|
| **Domain** | `Todo` entity, repository contract, use cases |
| **Data** | Models, local datasource, repository implementation |
| **Presentation** | Cubit, pages, and widgets |
| **Core** | DI, routing, theming |

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.10.1`)
- A device/emulator or Chrome for web

### Install & run

```bash
# Clone the repo and enter the project folder
cd vortextech_appdev_week2

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Run tests

```bash
flutter test
```

### Static analysis

```bash
flutter analyze
```

## Project Structure Details

### State management

`TodoCubit` holds the task list state and delegates all operations to use cases:

- `loadTodos()` — load tasks from local storage
- `addTodo(title)` — create a new task
- `toggleTodo(id)` — mark complete / incomplete
- `deleteTodo(id)` — remove a task

The UI listens via `BlocConsumer` for rebuilds and error snackbars.

### Local storage

Tasks are serialized to JSON and stored under the `todos` key in `SharedPreferences`. Data survives app restarts and hot restarts.

### Theming

Primary color: **`#0871EF`**

Theme tokens live in `lib/core/theming/`:

- `AppColors` — color palette
- `AppStyles` — font sizes, weights, and text styles
- `AppTheme` — full `ThemeData` for the app

### Routing

Named routes are defined in `Routes` and wired through `AppRouter`:

| Route | Screen |
|-------|--------|
| `/` | Todo list (`TodoPage`) |

To add a new screen, add a constant in `routes.dart` and a case in `app_router.dart`.

## License

This project is for educational use as part of the VortexTech App Development course.
