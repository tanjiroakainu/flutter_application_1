import 'package:flutter/material.dart';

enum FloodLevel {
  gutterDeep,
  halfTire,
  kneeLevel,
  tireDeep,
  noFlooding;

  String get displayName {
    switch (this) {
      case FloodLevel.gutterDeep:
        return 'Gutter Deep';
      case FloodLevel.halfTire:
        return 'Half-Tire';
      case FloodLevel.kneeLevel:
        return 'Knee Level';
      case FloodLevel.tireDeep:
        return 'Tire Deep';
      case FloodLevel.noFlooding:
        return 'No Flooding';
    }
  }

  String get description {
    switch (this) {
      case FloodLevel.gutterDeep:
        return '0-20 cm (0-8 inches)';
      case FloodLevel.halfTire:
        return '20-33 cm (8-13 inches)';
      case FloodLevel.kneeLevel:
        return '33-48 cm (13-19 inches)';
      case FloodLevel.tireDeep:
        return '48-66 cm (19-26 inches)';
      case FloodLevel.noFlooding:
        return '0 cm (No flooding expected)';
    }
  }

  Color get color {
    switch (this) {
      case FloodLevel.gutterDeep:
        return Colors.yellow;
      case FloodLevel.halfTire:
        return Colors.orange;
      case FloodLevel.kneeLevel:
        return Colors.orange;
      case FloodLevel.tireDeep:
        return Colors.red;
      case FloodLevel.noFlooding:
        return Colors.green;
    }
  }

  String get passabilityStatus {
    switch (this) {
      case FloodLevel.gutterDeep:
        return 'PATV (Passable to All Types of Vehicles)';
      case FloodLevel.halfTire:
        return 'NPLV (Not Passable to Light Vehicles)';
      case FloodLevel.kneeLevel:
        return 'NPLV (Not Passable to Light Vehicles)';
      case FloodLevel.tireDeep:
        return 'NPATV (Not Passable to All Types of Vehicles)';
      case FloodLevel.noFlooding:
        return 'PATV (Passable to All Types of Vehicles)';
    }
  }
}
