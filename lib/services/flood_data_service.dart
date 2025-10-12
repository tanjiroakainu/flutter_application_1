import '../models/campus_gate.dart';
import '../models/rainfall_advisory.dart';
import '../models/flood_level.dart';

class FloodDataService {
  static const Map<String, Map<RainfallAdvisory, FloodLevel>> _floodData = {
    'sv_gate': {
      RainfallAdvisory.yellow: FloodLevel.gutterDeep,
      RainfallAdvisory.orange: FloodLevel.gutterDeep,
      RainfallAdvisory.red: FloodLevel.kneeLevel,
    },
    'st_gate': {
      RainfallAdvisory.yellow: FloodLevel.gutterDeep,
      RainfallAdvisory.orange: FloodLevel.halfTire,
      RainfallAdvisory.red: FloodLevel.kneeLevel,
    },
    'cs_gate': {
      RainfallAdvisory.yellow: FloodLevel.gutterDeep,
      RainfallAdvisory.orange: FloodLevel.kneeLevel,
      RainfallAdvisory.red: FloodLevel.tireDeep,
    },
    'bed_gate': {
      RainfallAdvisory.yellow: FloodLevel.gutterDeep, // N/A in original data
      RainfallAdvisory.orange: FloodLevel.gutterDeep,
      RainfallAdvisory.red: FloodLevel.kneeLevel,
    },
    'oz_gate': {
      RainfallAdvisory.yellow: FloodLevel.gutterDeep, // N/A in original data
      RainfallAdvisory.orange: FloodLevel.gutterDeep, // N/A in original data
      RainfallAdvisory.red: FloodLevel.gutterDeep,
    },
  };

  static FloodLevel getFloodLevel(String gateId, RainfallAdvisory advisory) {
    return _floodData[gateId]?[advisory] ?? FloodLevel.gutterDeep;
  }

  static Map<String, FloodLevel> getAllFloodLevels(RainfallAdvisory advisory) {
    final Map<String, FloodLevel> levels = {};
    for (final gate in CampusGate.gates) {
      levels[gate.id] = getFloodLevel(gate.id, advisory);
    }
    return levels;
  }

  static List<Map<String, dynamic>> exportFloodData() {
    final List<Map<String, dynamic>> data = [];
    
    for (final gate in CampusGate.gates) {
      final gateData = <String, dynamic>{
        'gate_id': gate.id,
        'gate_name': gate.name,
        'gate_description': gate.description,
        'flood_levels': <String, dynamic>{},
      };
      
      for (final advisory in RainfallAdvisory.values) {
        final floodLevel = getFloodLevel(gate.id, advisory);
        (gateData['flood_levels'] as Map<String, dynamic>)[advisory.name] = {
          'level': floodLevel.name,
          'display_name': floodLevel.displayName,
          'description': floodLevel.description,
          'color': floodLevel.color.value,
          'passability': floodLevel.passabilityStatus,
        };
      }
      
      data.add(gateData);
    }
    
    return data;
  }

  static Map<String, dynamic> getSystemStats() {
    return {
      'total_gates': CampusGate.gates.length,
      'advisory_levels': RainfallAdvisory.values.length,
      'flood_levels': FloodLevel.values.length,
      'last_updated': DateTime.now().toIso8601String(),
    };
  }
}
