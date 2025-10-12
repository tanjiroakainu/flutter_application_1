import 'package:flutter/material.dart';

enum RainfallAdvisory {
  yellow,
  orange,
  red;

  String get displayName {
    switch (this) {
      case RainfallAdvisory.yellow:
        return 'Yellow';
      case RainfallAdvisory.orange:
        return 'Orange';
      case RainfallAdvisory.red:
        return 'Red';
    }
  }

  String get description {
    switch (this) {
      case RainfallAdvisory.yellow:
        return 'Light to moderate rainfall expected';
      case RainfallAdvisory.orange:
        return 'Heavy rainfall expected';
      case RainfallAdvisory.red:
        return 'Intense rainfall expected';
    }
  }

  Color get color {
    switch (this) {
      case RainfallAdvisory.yellow:
        return Colors.yellow;
      case RainfallAdvisory.orange:
        return Colors.orange;
      case RainfallAdvisory.red:
        return Colors.red;
    }
  }
}
