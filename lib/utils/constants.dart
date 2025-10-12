import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Flood Advisory System';
  static const String appVersion = '1.0.0';
  static const String universityName = 'Adamson University';
  
  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color secondaryColor = Colors.orange;
  static const Color successColor = Colors.green;
  static const Color warningColor = Colors.orange;
  static const Color errorColor = Colors.red;
  static const Color infoColor = Colors.blue;
  
  // Spacing
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Border Radius
  static const double defaultBorderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Demo Credentials
  static const Map<String, String> demoCredentials = {
    'admin@gmail.com': 'admin123',
  };
  
  // Gate Information
  static const Map<String, Map<String, dynamic>> gateInfo = {
    'sv_gate': {
      'name': 'SV Gate',
      'full_name': 'St. Vincent Vehicle and Pedestrian Entrance/Exit',
      'location': 'San Marcelino Street',
      'coordinates': {'lat': 14.6042, 'lng': 120.9822},
    },
    'st_gate': {
      'name': 'ST Gate',
      'full_name': 'St. Theresa Pedestrian Entrance/Exit',
      'location': 'San Marcelino Street',
      'coordinates': {'lat': 14.6035, 'lng': 120.9815},
    },
    'cs_gate': {
      'name': 'CS Gate',
      'full_name': 'Cardinal Santos Vehicle and Pedestrian Entrance/Exit',
      'location': 'San Marcelino Street',
      'coordinates': {'lat': 14.6038, 'lng': 120.9828},
    },
    'bed_gate': {
      'name': 'BED Gate',
      'full_name': 'BED Vehicle and Pedestrian Entrance/Exit',
      'location': 'Zobel Street',
      'coordinates': {'lat': 14.6030, 'lng': 120.9835},
    },
    'oz_gate': {
      'name': 'OZ Gate',
      'full_name': 'Ozanam Vehicle and Pedestrian Entrance/Exit',
      'location': 'Romualdez Street',
      'coordinates': {'lat': 14.6025, 'lng': 120.9810},
    },
  };
  
  // Flood Level Thresholds (in cm)
  static const Map<String, Map<String, int>> floodThresholds = {
    'gutter_deep': {'min': 0, 'max': 20},
    'half_tire': {'min': 20, 'max': 33},
    'knee_level': {'min': 33, 'max': 48},
    'tire_deep': {'min': 48, 'max': 66},
  };
  
  // Safety Messages
  static const Map<String, List<String>> safetyMessages = {
    'gutter_deep': [
      'Proceed with caution',
      'Watch for debris in water',
      'Avoid if you have mobility issues',
    ],
    'half_tire': [
      'Avoid driving through this area',
      'Use alternative routes if possible',
      'If walking, wear waterproof boots',
    ],
    'knee_level': [
      'Do not attempt to drive through',
      'Seek alternative routes',
      'If walking is necessary, use extreme caution',
    ],
    'tire_deep': [
      'Area is not passable for vehicles',
      'Avoid this location entirely',
      'Seek higher ground immediately',
    ],
  };
}
