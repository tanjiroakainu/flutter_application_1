import 'package:flutter/material.dart';
import 'rainfall_advisory.dart';
import 'flood_level.dart';

class CampusGate {
  final String id;
  final String name;
  final String description;
  final Offset position; // Position on the map (0.0 to 1.0)
  final Map<RainfallAdvisory, FloodLevel> floodLevels;

  const CampusGate({
    required this.id,
    required this.name,
    required this.description,
    required this.position,
    required this.floodLevels,
  });

  FloodLevel getFloodLevel(RainfallAdvisory advisory) {
    return floodLevels[advisory] ?? FloodLevel.gutterDeep;
  }

  static const List<CampusGate> gates = [
    // St. Vincent (SV) Site Gates
    CampusGate(
      id: 'sv_vehicle_pedestrian',
      name: 'SV Vehicle and Pedestrian Entrance/Exit',
      description: 'Main entrance to St. Vincent Site on San Marcelino Street',
      position: Offset(100, 120), // Position on campus map
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.gutterDeep,
        RainfallAdvisory.orange: FloodLevel.gutterDeep,
        RainfallAdvisory.red: FloodLevel.kneeLevel,
      },
    ),
    CampusGate(
      id: 'svp_church_gate',
      name: 'SVP Church Gate',
      description: 'St. Vincent de Paul Church Gate on Falcon Walkway',
      position: Offset(30, 150),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.gutterDeep,
        RainfallAdvisory.orange: FloodLevel.gutterDeep,
        RainfallAdvisory.red: FloodLevel.kneeLevel,
      },
    ),
    
    // St. Theresa (ST) / Ozanam (OZ) Sites Gates
    CampusGate(
      id: 'st_pedestrian',
      name: 'ST Pedestrian Entrance/Exit',
      description: 'St. Theresa Pedestrian Entrance/Exit on San Marcelino Street',
      position: Offset(100, 320),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.gutterDeep,
        RainfallAdvisory.orange: FloodLevel.halfTire,
        RainfallAdvisory.red: FloodLevel.kneeLevel,
      },
    ),
    CampusGate(
      id: 'st_service_gate',
      name: 'ST Service Gate',
      description: 'St. Theresa Service Gate on San Marcelino Street',
      position: Offset(120, 320),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.gutterDeep,
        RainfallAdvisory.orange: FloodLevel.gutterDeep,
        RainfallAdvisory.red: FloodLevel.kneeLevel,
      },
    ),
    CampusGate(
      id: 'oz_vehicle_pedestrian',
      name: 'OZ Vehicle and Pedestrian Entrance/Exit',
      description: 'Ozanam Vehicle and Pedestrian Entrance/Exit on Romualdez Street',
      position: Offset(50, 450),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.noFlooding,
        RainfallAdvisory.orange: FloodLevel.noFlooding,
        RainfallAdvisory.red: FloodLevel.gutterDeep,
      },
    ),
    CampusGate(
      id: 'oz_service_gate',
      name: 'OZ Service Gate',
      description: 'Ozanam Service Gate on Romualdez Street',
      position: Offset(70, 450),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.noFlooding,
        RainfallAdvisory.orange: FloodLevel.noFlooding,
        RainfallAdvisory.red: FloodLevel.gutterDeep,
      },
    ),
    
    // Cardinal Santos (CS) / BED Site Gates
    CampusGate(
      id: 'cs_vehicle_pedestrian',
      name: 'CS Vehicle and Pedestrian Entrance/Exit',
      description: 'Cardinal Santos Vehicle and Pedestrian Entrance/Exit on San Marcelino Street',
      position: Offset(300, 320),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.gutterDeep,
        RainfallAdvisory.orange: FloodLevel.kneeLevel,
        RainfallAdvisory.red: FloodLevel.tireDeep,
      },
    ),
    CampusGate(
      id: 'cs_annex_service_gate',
      name: 'CS Annex Service Gate',
      description: 'Cardinal Santos Annex Service Gate on San Marcelino Street',
      position: Offset(320, 320),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.gutterDeep,
        RainfallAdvisory.orange: FloodLevel.kneeLevel,
        RainfallAdvisory.red: FloodLevel.tireDeep,
      },
    ),
    CampusGate(
      id: 'bed_vehicle_pedestrian',
      name: 'BED Vehicle and Pedestrian Entrance/Exit',
      description: 'BED Vehicle and Pedestrian Entrance/Exit on Zobel Street',
      position: Offset(350, 450),
      floodLevels: {
        RainfallAdvisory.yellow: FloodLevel.noFlooding,
        RainfallAdvisory.orange: FloodLevel.gutterDeep,
        RainfallAdvisory.red: FloodLevel.kneeLevel,
      },
    ),
  ];
}
