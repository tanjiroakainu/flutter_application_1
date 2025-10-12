import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/prediction_tracking_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/prediction_record.dart';
import '../../models/rainfall_advisory.dart';
import '../../models/campus_gate.dart';

class PredictionHistoryScreen extends StatefulWidget {
  const PredictionHistoryScreen({super.key});

  @override
  State<PredictionHistoryScreen> createState() => _PredictionHistoryScreenState();
}

class _PredictionHistoryScreenState extends State<PredictionHistoryScreen> {
  RainfallAdvisory? _selectedAdvisoryFilter;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PredictionTrackingProvider>().loadPredictionHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prediction History'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Consumer2<PredictionTrackingProvider, AuthProvider>(
        builder: (context, predictionProvider, authProvider, child) {
          if (predictionProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final userPredictions = predictionProvider
              .getPredictionsByUser(authProvider.currentUser?.id ?? '');

          final filteredPredictions = _filterPredictions(userPredictions);

          if (filteredPredictions.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Predictions Found',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your flood prediction history will appear here.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Search and filter bar
              Container(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search predictions...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              ),

              // Statistics summary
              _buildStatisticsSummary(predictionProvider, userPredictions),

              // Predictions list
              Expanded(
                child: ListView.builder(
                  itemCount: filteredPredictions.length,
                  itemBuilder: (context, index) {
                    final prediction = filteredPredictions[index];
                    return _buildPredictionCard(prediction);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatisticsSummary(PredictionTrackingProvider provider, List<PredictionRecord> predictions) {
    if (predictions.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Prediction Statistics',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue[800],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  'Total Predictions',
                  predictions.length.toString(),
                  Icons.analytics,
                  Colors.blue,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'High Risk',
                  predictions.where((p) => p.highRiskGates >= 3).length.toString(),
                  Icons.warning,
                  Colors.red,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'Avg. Confidence',
                  '${(provider.getAverageConfidenceLevel() * 100).toStringAsFixed(1)}%',
                  Icons.trending_up,
                  Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildPredictionCard(PredictionRecord prediction) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: prediction.advisoryColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(
            Icons.water_drop,
            color: prediction.advisoryColor,
            size: 20,
          ),
        ),
        title: Text(
          prediction.summary,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Prediction Date: ${prediction.formattedSelectedDate}'),
                Text('Created: ${prediction.formattedTimestamp}'),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: prediction.riskColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        prediction.riskLevel,
                        style: TextStyle(
                          color: prediction.riskColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${(prediction.confidenceLevel * 100).toInt()}% confidence',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Weather and climate info
                Row(
                  children: [
                    Icon(Icons.cloud, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Text(
                      'Weather: ${prediction.weatherCondition}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.eco, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Text(
                      'Climate Factor: ${prediction.climateFactor}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Gate predictions
                Text(
                  'Gate Predictions:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: prediction.gatePredictions.entries.map((entry) {
                    final gate = CampusGate.gates.firstWhere(
                      (g) => g.id == entry.key,
                      orElse: () => CampusGate.gates.first,
                    );
                    final level = entry.value;
                    
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: level.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: level.color.withOpacity(0.5)),
                      ),
                      child: Text(
                        '${gate.name}: ${level.displayName}',
                        style: TextStyle(
                          color: level.color,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<PredictionRecord> _filterPredictions(List<PredictionRecord> predictions) {
    var filtered = predictions;

    // Filter by advisory
    if (_selectedAdvisoryFilter != null) {
      filtered = filtered.where((p) => p.selectedAdvisory == _selectedAdvisoryFilter).toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) =>
          p.summary.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.weatherCondition.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.climateFactor.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    return filtered;
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Predictions'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<RainfallAdvisory?>(
              value: _selectedAdvisoryFilter,
              decoration: const InputDecoration(
                labelText: 'Advisory Level',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem<RainfallAdvisory?>(
                  value: null,
                  child: Text('All Advisories'),
                ),
                ...RainfallAdvisory.values.map((advisory) => DropdownMenuItem<RainfallAdvisory?>(
                  value: advisory,
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        color: advisory.color,
                        margin: const EdgeInsets.only(right: 8),
                      ),
                      Text(advisory.displayName),
                    ],
                  ),
                )),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedAdvisoryFilter = value;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedAdvisoryFilter = null;
              });
              Navigator.pop(context);
            },
            child: const Text('Clear Filter'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
