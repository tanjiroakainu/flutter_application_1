# Flood Advisory System

A Flutter mobile application designed to display flood advisory information for Adamson University campus gates based on user-selected rainfall advisories.

## Overview

This is a demo system that provides flood level predictions for different campus gates based on NDRRMC (National Disaster Risk Reduction and Management Council) rainfall advisories. The system serves as a template application that can be easily edited to update results and outputs as needed.

## Features

### Core Features

1. **Rainfall Advisory Selection**
   - Users can select from Yellow, Orange, and Red rainfall advisories
   - Selection updates flood level information across the campus map

2. **Interactive Map of Gates**
   - Displays Adamson University campus map
   - Each campus gate is clickable and shows flood level information
   - Gates include: SV Gate, ST Gate, CS Gate, BED Gate, OZ Gate

3. **Flood Level Information**
   - Displays predicted flood levels for each gate
   - Flood levels: Gutter-deep, Half-tire, Knee-level, Tire-deep
   - Includes safety recommendations and passability status

4. **User Registration & Authentication**
   - **Registration**: Users can create accounts with username, email, and password
   - **Login**: Email-based authentication system
   - **User Roles**: 
     - **User**: Can view flood advisories and gate information
     - **Admin**: Additional access to admin dashboard with system management features

### Technical Features

- State management using Provider
- Responsive UI design
- Interactive campus map
- Real-time flood level updates
- Data persistence using SharedPreferences
- Role-based access control

## Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd flood_advisory_system
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

### Demo Credentials

- **Admin**: email: `admin@gmail.com`, password: `admin123`
- **Users**: Register through the registration screen

## Project Structure

```
lib/
├── models/           # Data models
│   ├── rainfall_advisory.dart
│   ├── flood_level.dart
│   ├── campus_gate.dart
│   └── user.dart
├── providers/        # State management
│   ├── auth_provider.dart
│   └── flood_advisory_provider.dart
├── screens/          # UI screens
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── registration_screen.dart
│   ├── home_screen.dart
│   ├── admin/
│   │   ├── admin_home_screen.dart
│   │   └── admin_dashboard_screen.dart
│   └── user/
│       ├── user_home_screen.dart
│       ├── advisory_selection_screen.dart
│       └── campus_map_screen.dart
├── widgets/          # Reusable widgets
│   ├── admin/
│   │   └── admin_stats_widget.dart
│   └── user/
│       ├── campus_map_widget.dart
│       └── gate_info_dialog.dart
├── services/         # Business logic
│   └── flood_data_service.dart
├── utils/            # Utilities
│   └── constants.dart
└── main.dart         # App entry point
```

## Data Structure

### Flood Level Predictions

The system uses pre-defined flood level data based on the provided specifications:

| Gate | Yellow Advisory | Orange Advisory | Red Advisory |
|------|----------------|-----------------|--------------|
| SV Gate | Gutter-deep | Gutter-deep | Knee-level |
| ST Gate | Gutter-deep | Half-tire | Knee-level |
| CS Gate | Gutter-deep | Knee-level | Tire-deep |
| BED Gate | Gutter-deep | Gutter-deep | Knee-level |
| OZ Gate | Gutter-deep | Gutter-deep | Gutter-deep |

### Flood Level Definitions

- **Gutter-deep**: 0-20 cm (8 inches) - PATV (Passable to All Types of Vehicles)
- **Half-tire**: 20-33 cm (10-13 inches) - NPLV (Not Passable to Light Vehicles)
- **Knee-level**: 33-48 cm (13-19 inches) - NPLV (Not Passable to Light Vehicles)
- **Tire-deep**: 48-66 cm (19-26 inches) - NPATV (Not Passable to All Types of Vehicles)

## Customization

### Adding New Gates

1. Update the `CampusGate.gates` list in `lib/models/campus_gate.dart`
2. Add flood level data for each advisory level
3. Update gate positions on the map

### Modifying Flood Data

1. Edit the flood level predictions in `lib/services/flood_data_service.dart`
2. Update the `_floodData` map with new values
3. Restart the application to see changes

### Adding New Advisory Levels

1. Add new values to the `RainfallAdvisory` enum
2. Update flood level data for all gates
3. Modify UI components to handle new advisory levels

## Dependencies

- `provider`: State management
- `shared_preferences`: Local data persistence
- `flutter_svg`: SVG image support
- `google_maps_flutter`: Map functionality (optional)
- `permission_handler`: Permission management

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contact

For questions or support, please contact the development team.

## Version History

- **v1.0.0**: Initial release with basic flood advisory functionality
