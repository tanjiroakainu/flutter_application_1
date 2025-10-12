import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flood_advisory_provider.dart';
import '../../widgets/user/interactive_campus_map.dart';
import '../../models/campus_gate.dart';
import '../../models/flood_level.dart';

class CampusMapScreen extends StatelessWidget {
  const CampusMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Adamson University Campus Map'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              context.read<FloodAdvisoryProvider>().clearSelection();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Map refreshed'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            tooltip: 'Refresh Map',
          ),
        ],
      ),
      body: Consumer<FloodAdvisoryProvider>(
        builder: (context, floodProvider, child) {
          if (!floodProvider.isAdvisorySelected) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.warning,
                    size: 64,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Advisory Selected',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please select a rainfall advisory first to view flood predictions.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Go Back'),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Prediction Summary
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        floodProvider.selectedAdvisory!.color.withOpacity(0.1),
                        floodProvider.selectedAdvisory!.color.withOpacity(0.05),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: floodProvider.selectedAdvisory!.color,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.water_drop,
                            color: floodProvider.selectedAdvisory!.color,
                            size: 32,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Flood Prediction Active',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: floodProvider.selectedAdvisory!.color,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.warning, size: 16, color: floodProvider.selectedAdvisory!.color),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Advisory: ${floodProvider.selectedAdvisory!.displayName}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: floodProvider.selectedAdvisory!.color,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Prediction Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  floodProvider.selectedAdvisory!.description,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Gate Statistics Summary
                _buildGateStatisticsSummary(floodProvider),
                const SizedBox(height: 20),
                
                // Instructions
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info, color: Colors.blue[700], size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'How to Use the Map',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '• Click on any gate (colored circles) to view detailed flood information\n'
                        '• Gate colors indicate flood levels based on the selected advisory\n'
                        '• Use the legend to understand flood level meanings\n'
                        '• Different campus areas are color-coded for easy identification',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Interactive Campus Map
                Container(
                  width: double.infinity,
                  height: 600,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: InteractiveCampusMap(),
                  ),
                ),
                const SizedBox(height: 20),

                // Gate List
                _buildGateList(context, floodProvider),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGateStatisticsSummary(FloodAdvisoryProvider floodProvider) {
    final gateStats = <FloodLevel, int>{};
    
    // Count gates by flood level
    for (final gate in CampusGate.gates) {
      final floodLevel = gate.getFloodLevel(floodProvider.selectedAdvisory!);
      gateStats[floodLevel] = (gateStats[floodLevel] ?? 0) + 1;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.analytics, color: Colors.grey[700], size: 20),
              const SizedBox(width: 8),
              Text(
                'Gate Flood Level Distribution',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: gateStats.entries.map((entry) {
              final floodLevel = entry.key;
              final count = entry.value;
              
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: floodLevel.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: floodLevel.color.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: floodLevel.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${floodLevel.displayName}: $count',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: floodLevel.color,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          Text(
            'Total Gates: ${CampusGate.gates.length}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGateList(BuildContext context, FloodAdvisoryProvider floodProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Campus Gates',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        ...CampusGate.gates.map((gate) {
          final floodLevel = gate.getFloodLevel(floodProvider.selectedAdvisory!);
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: floodLevel.color,
                  shape: BoxShape.circle,
                ),
              ),
              title: Text(
                gate.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(gate.description),
              trailing: Text(
                floodLevel.displayName,
                style: TextStyle(
                  color: floodLevel.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () => _showGateDetails(context, gate, floodLevel),
            ),
          );
        }).toList(),
      ],
    );
  }

  void _showGateDetails(BuildContext context, CampusGate gate, FloodLevel floodLevel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(gate.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(gate.description),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: floodLevel.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Flood Level: ${floodLevel.displayName}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: floodLevel.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Depth: ${floodLevel.description}'),
            const SizedBox(height: 8),
            Text('Passability: ${floodLevel.passabilityStatus}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  Color _getFloodLevelColor(FloodLevel floodLevel) {
    return floodLevel.color;
  }
}