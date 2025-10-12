import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math';
import '../models/prediction_record.dart';
import '../models/rainfall_advisory.dart';
import '../models/flood_level.dart';
import '../models/campus_gate.dart';
import '../models/user.dart';

class PredictionTrackingProvider extends ChangeNotifier {
  List<PredictionRecord> _predictionHistory = [];
  bool _isLoading = false;

  List<PredictionRecord> get predictionHistory => _predictionHistory;
  bool get isLoading => _isLoading;

  // Climate change factors for realistic predictions
  final List<String> _climateFactors = [
    'Increased rainfall intensity',
    'Urban heat island effect',
    'Deforestation impact',
    'Sea level rise influence',
    'Storm surge probability',
    'Drainage system capacity',
    'Soil saturation levels',
    'Wind pattern changes',
  ];

  final List<String> _weatherConditions = [
    'Heavy rainfall',
    'Moderate rainfall',
    'Light rainfall',
    'Thunderstorm',
    'Tropical depression',
    'Monsoon season',
    'El Niño effect',
    'La Niña effect',
  ];

  Future<void> loadPredictionHistory() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = prefs.getString('prediction_history');
      
      if (historyJson != null) {
        final List<dynamic> historyList = json.decode(historyJson);
        _predictionHistory = historyList
            .map((json) => PredictionRecord.fromJson(json))
            .toList();
      }
    } catch (e) {
      print('Error loading prediction history: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> savePredictionHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = json.encode(
        _predictionHistory.map((record) => record.toJson()).toList(),
      );
      await prefs.setString('prediction_history', historyJson);
    } catch (e) {
      print('Error saving prediction history: $e');
    }
  }

  Future<PredictionRecord> createPredictionRecord({
    required User user,
    required RainfallAdvisory advisory,
    DateTime? selectedDate,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate processing time for realistic prediction
    await Future.delayed(const Duration(seconds: 2));

    final random = Random();
    final climateFactor = _climateFactors[random.nextInt(_climateFactors.length)];
    final weatherCondition = _weatherConditions[random.nextInt(_weatherConditions.length)];
    
    // Calculate confidence level based on advisory and climate factors
    double confidenceLevel = _calculateConfidenceLevel(advisory, climateFactor);
    
    // Generate gate predictions with smart calculations
    final gatePredictions = _generateSmartPredictions(advisory, climateFactor, weatherCondition);

    final record = PredictionRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: user.id,
      username: user.username,
      selectedAdvisory: advisory,
      timestamp: DateTime.now(),
      selectedDate: selectedDate ?? DateTime.now(),
      gatePredictions: gatePredictions,
      weatherCondition: weatherCondition,
      climateFactor: climateFactor,
      confidenceLevel: confidenceLevel,
    );

    _predictionHistory.insert(0, record); // Add to beginning for recent first
    await savePredictionHistory();

    _isLoading = false;
    notifyListeners();

    return record;
  }

  double _calculateConfidenceLevel(RainfallAdvisory advisory, String climateFactor) {
    double baseConfidence = 0.85; // Base confidence level
    
    // Adjust based on advisory level
    switch (advisory) {
      case RainfallAdvisory.yellow:
        baseConfidence += 0.05; // Higher confidence for lower risk
        break;
      case RainfallAdvisory.orange:
        baseConfidence += 0.0; // Standard confidence
        break;
      case RainfallAdvisory.red:
        baseConfidence -= 0.05; // Lower confidence for extreme conditions
        break;
    }

    // Adjust based on climate factors
    if (climateFactor.contains('Urban heat island') || 
        climateFactor.contains('Drainage system')) {
      baseConfidence += 0.03;
    } else if (climateFactor.contains('Storm surge') || 
               climateFactor.contains('Sea level')) {
      baseConfidence -= 0.02;
    }

    return baseConfidence.clamp(0.7, 0.95);
  }

  Map<String, FloodLevel> _generateSmartPredictions(
    RainfallAdvisory advisory,
    String climateFactor,
    String weatherCondition,
  ) {
    final random = Random();
    final predictions = <String, FloodLevel>{};

    for (final gate in CampusGate.gates) {
      FloodLevel baseLevel = gate.getFloodLevel(advisory);
      
      // Apply climate change and weather modifications
      FloodLevel adjustedLevel = _applyClimateModifications(
        baseLevel,
        climateFactor,
        weatherCondition,
        gate,
        random,
      );

      predictions[gate.id] = adjustedLevel;
    }

    return predictions;
  }

  FloodLevel _applyClimateModifications(
    FloodLevel baseLevel,
    String climateFactor,
    String weatherCondition,
    CampusGate gate,
    Random random,
  ) {
    // Base level adjustments based on climate factors
    int levelAdjustment = 0;

    // Climate factor adjustments
    if (climateFactor.contains('Increased rainfall intensity')) {
      levelAdjustment += 1;
    }
    if (climateFactor.contains('Urban heat island effect')) {
      levelAdjustment += 1;
    }
    if (climateFactor.contains('Deforestation impact')) {
      levelAdjustment += 1;
    }
    if (climateFactor.contains('Sea level rise influence')) {
      levelAdjustment += 1;
    }
    if (climateFactor.contains('Storm surge probability')) {
      levelAdjustment += 2;
    }
    if (climateFactor.contains('Drainage system capacity')) {
      levelAdjustment -= 1;
    }
    if (climateFactor.contains('Soil saturation levels')) {
      levelAdjustment += 1;
    }

    // Weather condition adjustments
    if (weatherCondition.contains('Heavy rainfall') || 
        weatherCondition.contains('Thunderstorm')) {
      levelAdjustment += 1;
    }
    if (weatherCondition.contains('Tropical depression')) {
      levelAdjustment += 2;
    }
    if (weatherCondition.contains('Monsoon season')) {
      levelAdjustment += 1;
    }
    if (weatherCondition.contains('El Niño effect')) {
      levelAdjustment += 1;
    }

    // Gate-specific adjustments based on location
    if (gate.name.contains('SV') || gate.name.contains('St. Vincent')) {
      // Higher elevation, less prone to flooding
      levelAdjustment -= 1;
    }
    if (gate.name.contains('OZ') || gate.name.contains('Ozanam')) {
      // Lower elevation, more prone to flooding
      levelAdjustment += 1;
    }
    if (gate.name.contains('CS') || gate.name.contains('Cardinal Santos')) {
      // Near Estero de Balete, moderate risk
      levelAdjustment += 0;
    }
    if (gate.name.contains('BED')) {
      // Commercial area, better drainage
      levelAdjustment -= 1;
    }

    // Add some randomness for realistic variation
    levelAdjustment += random.nextInt(3) - 1; // -1, 0, or 1

    // Apply adjustments
    return _adjustFloodLevel(baseLevel, levelAdjustment);
  }

  FloodLevel _adjustFloodLevel(FloodLevel baseLevel, int adjustment) {
    final levels = FloodLevel.values;
    final currentIndex = levels.indexOf(baseLevel);
    final newIndex = (currentIndex + adjustment).clamp(0, levels.length - 1);
    return levels[newIndex];
  }

  List<PredictionRecord> getPredictionsByUser(String userId) {
    return _predictionHistory.where((record) => record.userId == userId).toList();
  }

  List<PredictionRecord> getPredictionsByAdvisory(RainfallAdvisory advisory) {
    return _predictionHistory.where((record) => record.selectedAdvisory == advisory).toList();
  }

  List<PredictionRecord> getRecentPredictions({int limit = 10}) {
    return _predictionHistory.take(limit).toList();
  }

  Map<RainfallAdvisory, int> getAdvisoryStatistics() {
    final stats = <RainfallAdvisory, int>{};
    for (final advisory in RainfallAdvisory.values) {
      stats[advisory] = _predictionHistory
          .where((record) => record.selectedAdvisory == advisory)
          .length;
    }
    return stats;
  }

  Map<String, int> getGateStatistics() {
    final stats = <String, int>{};
    for (final gate in CampusGate.gates) {
      stats[gate.name] = _predictionHistory
          .where((record) => 
              record.gatePredictions[gate.id] != FloodLevel.noFlooding)
          .length;
    }
    return stats;
  }

  double getAverageConfidenceLevel() {
    if (_predictionHistory.isEmpty) return 0.0;
    return _predictionHistory
        .map((record) => record.confidenceLevel)
        .reduce((a, b) => a + b) / _predictionHistory.length;
  }

  int getTotalPredictions() {
    return _predictionHistory.length;
  }

  int getHighRiskPredictions() {
    return _predictionHistory
        .where((record) => record.highRiskGates >= 3)
        .length;
  }

  Future<void> clearPredictionHistory() async {
    _predictionHistory.clear();
    await savePredictionHistory();
    notifyListeners();
  }

  Future<void> deletePredictionRecord(String recordId) async {
    _predictionHistory.removeWhere((record) => record.id == recordId);
    await savePredictionHistory();
    notifyListeners();
  }
}
