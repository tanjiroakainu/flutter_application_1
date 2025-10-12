import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/flood_advisory_provider.dart';
import '../../../models/rainfall_advisory.dart';

class FloodInfoFeature extends StatelessWidget {
  const FloodInfoFeature({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info, color: Colors.blue, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Flood Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer<FloodAdvisoryProvider>(
              builder: (context, floodProvider, child) {
                if (floodProvider.selectedAdvisory == null) {
                  return Column(
                    children: [
                      Icon(
                        Icons.warning_amber,
                        size: 48,
                        color: Colors.orange,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No Advisory Selected',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Select a rainfall advisory to view flood information',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    _buildFloodLevelInfo(floodProvider.selectedAdvisory!),
                    const SizedBox(height: 16),
                    _buildSafetyTips(floodProvider.selectedAdvisory!),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloodLevelInfo(RainfallAdvisory advisory) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: advisory.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: advisory.color,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Expected Flood Levels:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: advisory.color,
            ),
          ),
          const SizedBox(height: 8),
          _buildFloodLevelItem('Knee-level', '15-30 cm', Icons.person),
          _buildFloodLevelItem('Gutter-deep', '30-45 cm', Icons.water_drop),
          _buildFloodLevelItem('Half-tire', '45-60 cm', Icons.directions_car),
        ],
      ),
    );
  }

  Widget _buildFloodLevelItem(String level, String height, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            '$level: $height',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyTips(RainfallAdvisory advisory) {
    List<String> tips = [];
    
    switch (advisory) {
      case RainfallAdvisory.yellow:
        tips = [
          'Stay alert for weather updates',
          'Avoid low-lying areas',
          'Keep emergency supplies ready',
        ];
        break;
      case RainfallAdvisory.orange:
        tips = [
          'Avoid unnecessary travel',
          'Stay away from flood-prone areas',
          'Keep important documents safe',
          'Have evacuation plan ready',
        ];
        break;
      case RainfallAdvisory.red:
        tips = [
          'Stay indoors if possible',
          'Avoid all flood-prone areas',
          'Follow evacuation orders',
          'Keep emergency contacts handy',
          'Do not attempt to cross flooded roads',
        ];
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.blue[200]!,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.safety_check, color: Colors.blue[700], size: 20),
              const SizedBox(width: 8),
              Text(
                'Safety Tips:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...tips.map((tip) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: TextStyle(color: Colors.blue[700])),
                Expanded(
                  child: Text(
                    tip,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue[600],
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }
}
