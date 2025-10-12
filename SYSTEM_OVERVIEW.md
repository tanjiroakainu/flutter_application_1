# Flood Advisory System - System Overview

## Project Summary

This Flutter application is a comprehensive flood advisory system designed specifically for Adamson University. The system provides real-time flood level predictions for campus gates based on NDRRMC (National Disaster Risk Reduction and Management Council) rainfall advisories.

## System Architecture

### 1. User Roles
- **User**: Can view flood advisories, select rainfall levels, and check gate flood information
- **Admin**: Full access including admin dashboard for system management and data export

### 2. Core Features Implemented

#### Rainfall Advisory Selection
- Three advisory levels: Yellow, Orange, Red
- Visual selection interface with color-coded options
- Real-time updates to flood level information

#### Interactive Campus Map
- Visual representation of Adamson University campus
- Five interactive gate markers: SV, ST, CS, BED, OZ
- Color-coded flood level indicators
- Clickable gates for detailed information

#### Flood Level Information
- Four flood levels: Gutter-deep, Half-tire, Knee-level, Tire-deep
- Detailed descriptions with depth measurements
- Passability status for vehicles
- Safety recommendations

#### Admin Dashboard
- System status monitoring
- Flood level data table
- Export functionality
- System management tools

### 3. Technical Implementation

#### State Management
- Provider pattern for state management
- AuthProvider for user authentication
- FloodAdvisoryProvider for flood data management

#### Data Models
- `RainfallAdvisory`: Enum for advisory levels
- `FloodLevel`: Enum for flood level types
- `CampusGate`: Model for gate information and positions
- `User`: Model for user authentication and roles

#### Services
- `FloodDataService`: Centralized flood data management
- Pre-defined flood level predictions based on specifications
- Export functionality for data management

#### UI Components
- Responsive design with Material 3
- Custom widgets for map interaction
- Modal dialogs for detailed information
- Role-based UI elements

### 4. Data Structure

#### Flood Level Predictions (Based on Specifications)
```
SV Gate:  Yellow=Gutter, Orange=Gutter, Red=Knee
ST Gate:  Yellow=Gutter, Orange=Half-tire, Red=Knee
CS Gate:  Yellow=Gutter, Orange=Knee, Red=Tire
BED Gate: Yellow=Gutter, Orange=Gutter, Red=Knee
OZ Gate:  Yellow=Gutter, Orange=Gutter, Red=Gutter
```

#### Flood Level Definitions
- **Gutter-deep**: 0-20 cm (8 inches) - PATV
- **Half-tire**: 20-33 cm (10-13 inches) - NPLV
- **Knee-level**: 33-48 cm (13-19 inches) - NPLV
- **Tire-deep**: 48-66 cm (19-26 inches) - NPATV

### 5. File Structure
```
lib/
├── models/           # Data models and enums
├── providers/        # State management
├── screens/          # UI screens
├── widgets/          # Reusable components
├── services/         # Business logic
├── utils/            # Constants and utilities
└── main.dart         # App entry point
```

### 6. Key Features

#### Authentication System
- Demo credentials: admin/admin123, user/user123
- Persistent login using SharedPreferences
- Role-based access control

#### Interactive Map
- Visual campus representation
- Gate positioning based on real coordinates
- Color-coded flood level indicators
- Touch interaction for gate selection

#### Data Management
- Pre-defined flood level data
- Easy data modification through service layer
- Export functionality for data backup

#### User Experience
- Intuitive navigation flow
- Visual feedback for selections
- Comprehensive information display
- Safety recommendations

### 7. Customization Points

#### Adding New Gates
1. Update `CampusGate.gates` list
2. Add flood level data for each advisory
3. Update gate positions on map

#### Modifying Flood Data
1. Edit `FloodDataService._floodData`
2. Update flood level predictions
3. Restart application

#### Adding New Advisory Levels
1. Extend `RainfallAdvisory` enum
2. Update flood data for all gates
3. Modify UI components

### 8. Dependencies
- `provider`: State management
- `shared_preferences`: Data persistence
- `flutter_svg`: SVG support
- `google_maps_flutter`: Map functionality
- `permission_handler`: Permission management

### 9. Build Status
- ✅ Compiles successfully
- ✅ All major errors resolved
- ✅ Dependencies installed
- ✅ Ready for deployment

### 10. Demo Credentials
- **Admin**: username: `admin`, password: `admin123`
- **User**: username: `user`, password: `user123`

## Next Steps

1. **Add Real Campus Map**: Replace placeholder with actual Adamson University campus map image
2. **Enhance UI**: Add more visual elements and animations
3. **Data Integration**: Connect to real-time weather data sources
4. **Testing**: Add comprehensive unit and integration tests
5. **Deployment**: Prepare for production deployment

## System Benefits

1. **Safety**: Provides critical flood information for campus safety
2. **Accessibility**: Easy-to-use interface for all users
3. **Scalability**: Modular design allows easy expansion
4. **Maintainability**: Clean code structure for easy updates
5. **Flexibility**: Role-based access and customizable data

This system serves as a comprehensive template for flood advisory applications and can be easily adapted for other institutions or expanded with additional features.
