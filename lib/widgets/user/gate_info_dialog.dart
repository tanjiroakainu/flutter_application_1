import 'package:flutter/material.dart';
import '../../models/campus_gate.dart';
import '../../models/flood_level.dart';
import '../../models/rainfall_advisory.dart';

class GateInfoDialog extends StatelessWidget {
  final CampusGate gate;
  final FloodLevel floodLevel;
  final RainfallAdvisory advisory;

  const GateInfoDialog({
    super.key,
    required this.gate,
    required this.floodLevel,
    required this.advisory,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
          maxWidth: MediaQuery.of(context).size.width * 0.9,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Header
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: floodLevel.color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(
                    Icons.location_on,
                    color: floodLevel.color,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        gate.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        gate.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Current advisory info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: advisory.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: advisory.color),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warning, color: advisory.color),
                      const SizedBox(width: 8),
                      Text(
                        'Current Advisory: ${advisory.displayName}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: advisory.color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    advisory.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Flood level prediction
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: floodLevel.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: floodLevel.color),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.water_drop, color: floodLevel.color),
                      const SizedBox(width: 8),
                      Text(
                        'Predicted Flood Level: ${floodLevel.displayName}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: floodLevel.color,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Depth: ${floodLevel.description}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Passability: ${floodLevel.passabilityStatus}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Safety recommendations
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.blue[700]),
                      const SizedBox(width: 8),
                      Text(
                        'Safety Recommendations',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ..._getSafetyRecommendations(floodLevel).map((recommendation) => 
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('• ', style: TextStyle(color: Colors.blue[700])),
                          Expanded(
                            child: Text(
                              recommendation,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Close'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Could add functionality to share or save this information
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Information saved to favorites')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: floodLevel.color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Save Info'),
                  ),
                ),
              ],
            ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> _getSafetyRecommendations(FloodLevel level) {
    switch (level) {
      case FloodLevel.gutterDeep:
        return [
          'Proceed with caution',
          'Watch for debris in water',
          'Avoid if you have mobility issues',
        ];
      case FloodLevel.halfTire:
        return [
          'Avoid driving through this area',
          'Use alternative routes if possible',
          'If walking, wear waterproof boots',
        ];
      case FloodLevel.kneeLevel:
        return [
          'Do not attempt to drive through',
          'Seek alternative routes',
          'If walking is necessary, use extreme caution',
        ];
      case FloodLevel.tireDeep:
        return [
          'Area is not passable for vehicles',
          'Avoid this location entirely',
          'Seek higher ground immediately',
        ];
      case FloodLevel.noFlooding:
        return [
          'Stay vigilant and monitor weather updates.',
          'Prepare an emergency kit.',
        ];
    }
  }
}
