import 'package:flutter/material.dart';
import '../models/rainfall_advisory.dart';
import '../models/campus_gate.dart';
import '../models/flood_level.dart';
import '../models/user.dart';
import 'prediction_tracking_provider.dart';

class FloodAdvisoryProvider extends ChangeNotifier {
  RainfallAdvisory? _selectedAdvisory;
  CampusGate? _selectedGate;
  bool _isAdvisorySelected = false;

  RainfallAdvisory? get selectedAdvisory => _selectedAdvisory;
  CampusGate? get selectedGate => _selectedGate;
  bool get isAdvisorySelected => _isAdvisorySelected;

  void selectAdvisory(RainfallAdvisory advisory) {
    _selectedAdvisory = advisory;
    _isAdvisorySelected = true;
    notifyListeners();
  }

  Future<void> createPredictionRecord({
    required User user,
    required PredictionTrackingProvider predictionProvider,
    DateTime? selectedDate,
  }) async {
    if (_selectedAdvisory != null) {
      await predictionProvider.createPredictionRecord(
        user: user,
        advisory: _selectedAdvisory!,
        selectedDate: selectedDate,
      );
    }
  }

  void selectGate(CampusGate gate) {
    _selectedGate = gate;
    notifyListeners();
  }

  void clearSelection() {
    _selectedAdvisory = null;
    _selectedGate = null;
    _isAdvisorySelected = false;
    notifyListeners();
  }

  void resetAdvisory() {
    _selectedAdvisory = null;
    _isAdvisorySelected = false;
    _selectedGate = null;
    notifyListeners();
  }

  FloodLevel? getFloodLevelForSelectedGate() {
    if (_selectedGate != null && _selectedAdvisory != null) {
      return _selectedGate!.getFloodLevel(_selectedAdvisory!);
    }
    return null;
  }

  List<CampusGate> getGatesWithFloodLevels() {
    if (_selectedAdvisory == null) return [];
    
    return CampusGate.gates;
  }
}
