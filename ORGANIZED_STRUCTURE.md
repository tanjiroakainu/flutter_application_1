# Flood Advisory System - Organized Structure

## Project Organization

The system has been reorganized to clearly separate admin and user functionality into distinct folders and files.

## Folder Structure

```
lib/
├── main.dart                     # App entry point
├── models/                       # Shared data models
│   ├── campus_gate.dart
│   ├── flood_level.dart
│   ├── rainfall_advisory.dart
│   └── user.dart
├── providers/                    # State management
│   ├── auth_provider.dart
│   └── flood_advisory_provider.dart
├── screens/                      # Screen organization
│   ├── home_screen.dart          # Main router (admin/user)
│   ├── login_screen.dart         # Shared login
│   ├── splash_screen.dart        # Shared splash
│   ├── admin/                    # Admin-specific screens
│   │   ├── admin_home_screen.dart
│   │   └── admin_dashboard_screen.dart
│   └── user/                     # User-specific screens
│       ├── user_home_screen.dart
│       ├── advisory_selection_screen.dart
│       └── campus_map_screen.dart
├── widgets/                      # Widget organization
│   ├── admin/                    # Admin-specific widgets
│   │   └── admin_stats_widget.dart
│   └── user/                     # User-specific widgets
│       ├── campus_map_widget.dart
│       └── gate_info_dialog.dart
├── services/                     # Business logic
│   └── flood_data_service.dart
└── utils/                        # Utilities
    └── constants.dart
```

## User vs Admin Separation

### User Features
- **Screens**: `user_home_screen.dart`, `advisory_selection_screen.dart`, `campus_map_screen.dart`
- **Widgets**: `campus_map_widget.dart`, `gate_info_dialog.dart`
- **Functionality**:
  - Select rainfall advisory levels
  - View campus map with flood indicators
  - Check gate-specific flood information
  - Basic system information

### Admin Features
- **Screens**: `admin_home_screen.dart`, `admin_dashboard_screen.dart`
- **Widgets**: `admin_stats_widget.dart`
- **Functionality**:
  - System statistics and monitoring
  - Data export capabilities
  - System management tools
  - Advanced flood data table
  - Backup and reset functions

## Key Improvements

### 1. Clear Separation of Concerns
- User and admin functionality are completely separated
- Each role has its own dedicated screens and widgets
- Shared components remain in the root level

### 2. Simplified Navigation
- Main `home_screen.dart` acts as a router
- Automatically directs users to appropriate home screen based on role
- Clean, role-specific interfaces

### 3. Maintainable Structure
- Easy to add new user or admin features
- Clear file organization makes development easier
- Reduced complexity in individual files

### 4. Role-Based Access
- Users see only user-relevant features
- Admins see only admin-relevant features
- No confusion about available functionality

## File Responsibilities

### Core Files (Shared)
- `main.dart`: App initialization and routing
- `models/`: Data structures used by both roles
- `providers/`: State management for both roles
- `services/`: Business logic and data management
- `utils/`: Constants and utilities

### User Files
- `user_home_screen.dart`: User dashboard with flood advisory features
- `advisory_selection_screen.dart`: Rainfall advisory selection
- `campus_map_screen.dart`: Interactive campus map
- `campus_map_widget.dart`: Map visualization component
- `gate_info_dialog.dart`: Gate information popup

### Admin Files
- `admin_home_screen.dart`: Admin dashboard with system overview
- `admin_dashboard_screen.dart`: Detailed system management
- `admin_stats_widget.dart`: System statistics display

## Benefits of This Organization

1. **Clarity**: Easy to understand what belongs to which role
2. **Maintainability**: Changes to user features don't affect admin features
3. **Scalability**: Easy to add new features for specific roles
4. **Security**: Clear separation prevents accidental access to admin features
5. **Development**: Developers can focus on specific role functionality

## Usage

### For Users
1. Login with user credentials
2. Automatically directed to user home screen
3. Access flood advisory and map features
4. Simple, focused interface

### For Admins
1. Login with admin credentials
2. Automatically directed to admin home screen
3. Access system management and monitoring
4. Advanced administrative tools

## Build Status
- ✅ Successfully compiles
- ✅ All imports resolved correctly
- ✅ No major errors
- ✅ Ready for deployment

This organized structure provides a clean, maintainable, and scalable foundation for the flood advisory system while keeping user and admin functionality clearly separated.
