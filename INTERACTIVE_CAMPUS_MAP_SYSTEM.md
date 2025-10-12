# Interactive Campus Map System

## Overview
The Interactive Campus Map System is a comprehensive feature that provides users with a visual, interactive representation of Adamson University's campus layout, complete with clickable gates that display flood level predictions based on selected rainfall advisories.

## System Features

### 1. Interactive Campus Map
- **Visual Representation**: Accurate campus layout based on the official Adamson University campus map
- **Color-Coded Sites**: Three distinct campus areas with proper color coding:
  - **St. Vincent (SV) Site** (Blue): North of San Marcelino Street
  - **St. Theresa (ST) / Ozanam (OZ) Sites** (Green): South of San Marcelino Street, West of Estero de Balete
  - **Cardinal Santos (CS) / BED Site** (Red): South of San Marcelino Street, East of Estero de Balete
- **Estero de Balete**: Visual representation of the river that runs through campus
- **Street Layout**: San Marcelino Street, Romualdez Street, Zobel Street, and Falcon Walkway

### 2. Clickable Gates
The system includes 9 interactive gates based on the actual campus map:

#### St. Vincent (SV) Site Gates:
- **SV Vehicle and Pedestrian Entrance/Exit** (San Marcelino Street)
- **SVP Church Gate** (Falcon Walkway)

#### St. Theresa (ST) / Ozanam (OZ) Sites Gates:
- **ST Pedestrian Entrance/Exit** (San Marcelino Street)
- **ST Service Gate** (San Marcelino Street)
- **OZ Vehicle and Pedestrian Entrance/Exit** (Romualdez Street)
- **OZ Service Gate** (Romualdez Street)

#### Cardinal Santos (CS) / BED Site Gates:
- **CS Vehicle and Pedestrian Entrance/Exit** (San Marcelino Street)
- **CS Annex Service Gate** (San Marcelino Street)
- **BED Vehicle and Pedestrian Entrance/Exit** (Zobel Street)

### 3. Flood Level Predictions
Each gate displays flood level predictions based on the selected rainfall advisory:
- **Yellow Advisory**: Knee-level (15-30 cm)
- **Orange Advisory**: Gutter-deep (30-45 cm)
- **Red Advisory**: Half-tire (45-60 cm)

### 4. Visual Indicators
- **Gate Colors**: Change based on flood severity
  - Yellow: Low flood risk
  - Orange: Medium flood risk
  - Red: High flood risk
- **Interactive Elements**: Hover effects and click animations
- **Legend**: Clear visual guide for map interpretation

## Technical Implementation

### Files Created/Modified

#### 1. Interactive Campus Map Widget
**File**: `lib/widgets/user/interactive_campus_map.dart`
- Custom painted campus map with accurate layout
- Interactive gate positioning system
- Flood level color coding
- Touch interaction handling

#### 2. Updated Campus Gate Model
**File**: `lib/models/campus_gate.dart`
- Added all 9 gates from the actual campus map
- Accurate positioning coordinates
- Flood level predictions for each advisory level
- Detailed descriptions and locations

#### 3. Enhanced Campus Map Screen
**File**: `lib/screens/user/campus_map_screen.dart`
- Full-screen interactive map view
- Current advisory information display
- Instructions and usage guide
- Flood level legend
- Gate list dialog

#### 4. Updated Campus Map Feature
**File**: `lib/screens/user/features/campus_map_feature.dart`
- Interactive map preview in dashboard
- Conditional rendering based on advisory selection
- Seamless navigation to full map view

### Key Components

#### InteractiveCampusMap Widget
```dart
class InteractiveCampusMap extends StatelessWidget {
  // Custom campus map with:
  // - Background campus layout
  // - Estero de Balete river
  // - Color-coded campus sites
  // - Interactive clickable gates
  // - Visual legend
}
```

#### CampusMapPainter
```dart
class CampusMapPainter extends CustomPainter {
  // Custom painting for:
  // - Street layout (San Marcelino, Romualdez, Zobel, Falcon)
  // - Campus boundaries
  // - Street labels
}
```

#### Gate Interaction System
```dart
// Each gate includes:
- Position coordinates
- Flood level predictions per advisory
- Click handling
- Visual feedback
- Information display
```

## User Experience

### 1. Dashboard Integration
- **Map Preview**: Shows interactive map when advisory is selected
- **Quick Access**: One-click navigation to full map view
- **Visual Feedback**: Clear indication of map availability

### 2. Full Map Experience
- **Immersive View**: Full-screen interactive campus map
- **Current Advisory Display**: Shows selected rainfall advisory
- **Instructions**: Clear guidance on how to use the map
- **Legend**: Visual guide for flood levels and campus areas

### 3. Gate Interaction
- **Click to View**: Tap any gate to see flood predictions
- **Detailed Information**: Gate name, description, and flood level
- **Advisory Context**: Information specific to selected advisory
- **Visual Feedback**: Color-coded flood severity

### 4. Navigation
- **Back to Dashboard**: Easy return to main interface
- **Gate List**: View all gates in a list format
- **Refresh**: Reset map and selections

## Flood Level System

### Advisory-Based Predictions
Each gate has specific flood level predictions for each advisory:

#### Yellow Advisory (Low Risk)
- Most gates: Knee-level (15-30 cm)
- Some gates: Gutter-deep (30-45 cm)

#### Orange Advisory (Medium Risk)
- Most gates: Gutter-deep (30-45 cm)
- Some gates: Half-tire (45-60 cm)

#### Red Advisory (High Risk)
- Most gates: Half-tire (45-60 cm)
- Some gates: Gutter-deep (30-45 cm)

### Visual Color Coding
- **Yellow Circles**: Knee-level flood risk
- **Orange Circles**: Gutter-deep flood risk
- **Red Circles**: Half-tire flood risk
- **Gray Circles**: No advisory selected

## Campus Layout Accuracy

### Geographic Features
- **Estero de Balete**: Central river running through campus
- **San Marcelino Street**: Main horizontal street dividing campus
- **Romualdez Street**: Southern boundary of ST/OZ sites
- **Zobel Street**: Eastern boundary of CS/BED site
- **Falcon Walkway**: Western boundary of SV site

### Site Organization
- **St. Vincent Site**: Upper campus area with church and main buildings
- **St. Theresa/Ozanam Sites**: Lower left campus with academic buildings
- **Cardinal Santos/BED Site**: Lower right campus with commercial and residential areas

## Integration with Existing System

### Advisory Selection Integration
- Map updates automatically when advisory is selected
- Gate colors change based on selected advisory
- Flood predictions update in real-time

### User Dashboard Integration
- Map preview in campus map feature
- Conditional rendering based on advisory selection
- Seamless navigation between features

### Admin System Integration
- Map accessible through admin dashboard
- Same interactive functionality for administrators
- Consistent user experience across roles

## Technical Specifications

### Performance
- **Efficient Rendering**: Custom painting for optimal performance
- **Smooth Interactions**: Responsive touch handling
- **Memory Efficient**: Minimal widget tree overhead

### Responsiveness
- **Adaptive Layout**: Works on different screen sizes
- **Touch Friendly**: Appropriate touch targets for mobile
- **Visual Clarity**: Clear visual hierarchy and contrast

### Accessibility
- **Clear Labels**: Descriptive text for all elements
- **Color Coding**: Consistent color scheme
- **Touch Targets**: Adequate size for interaction

## Future Enhancements

### Potential Improvements
1. **Real-time Updates**: Integration with actual weather data
2. **Historical Data**: View past flood predictions
3. **Notifications**: Alert system for high-risk areas
4. **Offline Support**: Cached map data for offline use
5. **3D Visualization**: Enhanced visual representation

### Scalability
- **Additional Gates**: Easy to add new gates
- **More Advisories**: Support for additional advisory levels
- **Custom Predictions**: User-defined flood level calculations

## Summary

The Interactive Campus Map System provides a comprehensive, user-friendly interface for viewing flood predictions across Adamson University's campus. With accurate geographic representation, interactive gate functionality, and seamless integration with the existing flood advisory system, it offers users an intuitive way to understand and respond to flood risks on campus.

The system is fully functional, production-ready, and provides a solid foundation for future enhancements and real-world deployment at Adamson University.
