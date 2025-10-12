import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/flood_advisory_provider.dart';
import '../../../models/rainfall_advisory.dart';

class AdvisorySelectionFeature extends StatelessWidget {
  const AdvisorySelectionFeature({super.key});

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
                Icon(Icons.warning, color: Colors.orange, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Rainfall Advisory',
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
                return Column(
                  children: [
                    if (floodProvider.selectedAdvisory != null) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: floodProvider.selectedAdvisory!.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: floodProvider.selectedAdvisory!.color,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              floodProvider.selectedAdvisory!.displayName,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: floodProvider.selectedAdvisory!.color,
                              ),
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
                      const SizedBox(height: 16),
                    ],
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _showAdvisorySelectionDialog(context);
                        },
                        icon: Icon(Icons.edit),
                        label: Text(
                          floodProvider.selectedAdvisory != null
                              ? 'Change Advisory'
                              : 'Select Advisory',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAdvisorySelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Rainfall Advisory'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: RainfallAdvisory.values.length,
            itemBuilder: (context, index) {
              final advisory = RainfallAdvisory.values[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(Icons.cloud, color: advisory.color),
                  title: Text(
                    advisory.displayName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: advisory.color,
                    ),
                  ),
                  subtitle: Text(advisory.description),
                  onTap: () {
                    context.read<FloodAdvisoryProvider>().selectAdvisory(advisory);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${advisory.displayName} selected'),
                        backgroundColor: advisory.color,
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }
}
