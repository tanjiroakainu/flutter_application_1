import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/flood_advisory_provider.dart';
import '../advisory_selection_screen.dart';
import '../campus_map_screen.dart';
import '../prediction_history_screen.dart';

class QuickActionsFeature extends StatelessWidget {
  const QuickActionsFeature({super.key});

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
                Icon(Icons.dashboard, color: Colors.purple, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: [
                _buildActionCard(
                  context,
                  icon: Icons.warning,
                  title: 'Select Advisory',
                  subtitle: 'Choose rainfall level',
                  color: Colors.orange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AdvisorySelectionScreen(),
                      ),
                    );
                  },
                ),
                _buildActionCard(
                  context,
                  icon: Icons.map,
                  title: 'Campus Map',
                  subtitle: 'View flood levels',
                  color: Colors.green,
                  onTap: () {
                    context.read<FloodAdvisoryProvider>().isAdvisorySelected
                        ? Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CampusMapScreen(),
                            ),
                          )
                        : ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please select an advisory first'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                  },
                ),
                _buildActionCard(
                  context,
                  icon: Icons.refresh,
                  title: 'Reset',
                  subtitle: 'Clear selections',
                  color: Colors.red,
                  onTap: () {
                    context.read<FloodAdvisoryProvider>().clearSelection();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Selections cleared'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  },
                ),
                _buildActionCard(
                  context,
                  icon: Icons.history,
                  title: 'Prediction History',
                  subtitle: 'View past predictions',
                  color: Colors.purple,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PredictionHistoryScreen(),
                      ),
                    );
                  },
                ),
                _buildActionCard(
                  context,
                  icon: Icons.help,
                  title: 'Help',
                  subtitle: 'Get assistance',
                  color: Colors.blue,
                  onTap: () {
                    _showHelpDialog(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: color,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.help, color: Colors.blue),
            const SizedBox(width: 8),
            Text('How to Use the System'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHelpSection(
                '1. Select Advisory',
                'Choose the current rainfall advisory level (Yellow, Orange, or Red) to view corresponding flood predictions.',
                Icons.warning,
                Colors.orange,
              ),
              const SizedBox(height: 16),
              _buildHelpSection(
                '2. View Campus Map',
                'After selecting an advisory, view the interactive campus map to see flood levels at different gates.',
                Icons.map,
                Colors.green,
              ),
              const SizedBox(height: 16),
              _buildHelpSection(
                '3. Check Gate Details',
                'Click on any gate on the map to see detailed flood level predictions for that location.',
                Icons.location_on,
                Colors.blue,
              ),
              const SizedBox(height: 16),
              _buildHelpSection(
                '4. Safety Information',
                'Review safety tips and flood level information based on your selected advisory.',
                Icons.safety_check,
                Colors.red,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Got it'),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpSection(String title, String description, IconData icon, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
