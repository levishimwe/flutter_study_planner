# Study Planner App

A Flutter application for managing study tasks with calendar integration and local storage.

## Features

### Core Features
- **Task Management**: Create tasks with title, description, due date, and optional reminder
- **Today's Tasks**: View all tasks due today in a dedicated screen
- **Calendar View**: Monthly calendar with task highlighting and date selection
- **Reminder System**: Pop-up alerts for tasks with reminder times
- **Local Storage**: Tasks persist using SharedPreferences (JSON format)

### Navigation
- **Bottom Navigation Bar** with three screens:
  - Today: Shows today's tasks
  - Calendar: Monthly view with task selection
  - Settings: App configuration

### Settings
- Toggle reminders on/off
- Display storage method information
- App version details

## Architecture

### Project Structure
```
lib/
├── models/
│   └── task.dart              # Task data model
├── screens/
│   ├── today_screen.dart      # Today's tasks view
│   ├── calendar_screen.dart   # Calendar with task display
│   ├── settings_screen.dart   # App settings
│   └── add_task_screen.dart   # Task creation form
├── services/
│   └── storage_service.dart   # SharedPreferences storage
├── widgets/
│   └── task_tile.dart         # Reusable task display widget
└── main.dart                  # App entry point
```

### Key Components

#### Task Model
- Serializable to/from JSON
- Required: id, title, dueDate
- Optional: description, reminderTime

#### Storage Service
- Uses SharedPreferences for persistence
- Stores tasks as JSON strings
- Manages reminder settings

#### Widgets Used
- **Scaffold**: App structure
- **AppBar**: Screen headers
- **BottomNavigationBar**: Main navigation
- **ListView**: Task lists
- **Card/ListTile**: Task display
- **Form/TextFormField**: Task input
- **TableCalendar**: Calendar widget
- **DatePicker/TimePicker**: Date/time selection
- **Switch**: Settings toggle
- **FloatingActionButton**: Add task button

## Setup Instructions

1. Ensure Flutter SDK is installed
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Dependencies

- `shared_preferences`: Local data storage
- `table_calendar`: Calendar widget
- `cupertino_icons`: iOS-style icons

## Usage

1. **Adding Tasks**: Use the floating action button on Today screen
2. **Viewing Tasks**: Navigate between Today and Calendar screens
3. **Calendar**: Tap dates to see tasks for that day
4. **Reminders**: Enable in Settings, get alerts for upcoming tasks
5. **Persistence**: Tasks automatically save and reload on app restart