import 'package:flutter/material.dart';
import 'rainfall_advisory.dart';
import 'flood_level.dart';

class PredictionRecord {
  final String id;
  final String userId;
  final String username;
  final RainfallAdvisory selectedAdvisory;
  final DateTime timestamp;
  final DateTime selectedDate;
  final Map<String, FloodLevel> gatePredictions;
  final String weatherCondition;
  final String climateFactor;
  final double confidenceLevel;

  const PredictionRecord({
    required this.id,
    required this.userId,
    required this.username,
    required this.selectedAdvisory,
    required this.timestamp,
    required this.selectedDate,
    required this.gatePredictions,
    required this.weatherCondition,
    required this.climateFactor,
    required this.confidenceLevel,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'username': username,
      'selectedAdvisory': selectedAdvisory.name,
      'timestamp': timestamp.toIso8601String(),
      'selectedDate': selectedDate.toIso8601String(),
      'gatePredictions': gatePredictions.map((key, value) => MapEntry(key, value.name)),
      'weatherCondition': weatherCondition,
      'climateFactor': climateFactor,
      'confidenceLevel': confidenceLevel,
    };
  }

  factory PredictionRecord.fromJson(Map<String, dynamic> json) {
    return PredictionRecord(
      id: json['id'],
      userId: json['userId'],
      username: json['username'],
      selectedAdvisory: RainfallAdvisory.values.firstWhere(
        (e) => e.name == json['selectedAdvisory'],
        orElse: () => RainfallAdvisory.yellow,
      ),
      timestamp: DateTime.parse(json['timestamp']),
      selectedDate: DateTime.parse(json['selectedDate'] ?? json['timestamp']),
      gatePredictions: (json['gatePredictions'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, FloodLevel.values.firstWhere(
          (e) => e.name == value,
          orElse: () => FloodLevel.noFlooding,
        )),
      ),
      weatherCondition: json['weatherCondition'],
      climateFactor: json['climateFactor'],
      confidenceLevel: json['confidenceLevel'].toDouble(),
    );
  }

  String get formattedTimestamp {
    return '${timestamp.day}/${timestamp.month}/${timestamp.year} ${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
  }

  String get formattedSelectedDate {
    return '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}';
  }

  String get advisoryDisplayName {
    return selectedAdvisory.displayName;
  }

  Color get advisoryColor {
    return selectedAdvisory.color;
  }

  int get totalGates {
    return gatePredictions.length;
  }

  int get gatesWithFlooding {
    return gatePredictions.values.where((level) => level != FloodLevel.noFlooding).length;
  }

  int get highRiskGates {
    return gatePredictions.values.where((level) => 
      level == FloodLevel.kneeLevel || level == FloodLevel.tireDeep
    ).length;
  }

  String get riskLevel {
    if (highRiskGates >= 3) return 'HIGH RISK';
    if (highRiskGates >= 1) return 'MEDIUM RISK';
    return 'LOW RISK';
  }

  Color get riskColor {
    if (highRiskGates >= 3) return Colors.red;
    if (highRiskGates >= 1) return Colors.orange;
    return Colors.green;
  }

  String get summary {
    return '${advisoryDisplayName} Advisory - ${gatesWithFlooding}/${totalGates} gates affected - $riskLevel';
  }
}
