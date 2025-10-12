import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/prediction_tracking_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/prediction_record.dart';
import '../../models/rainfall_advisory.dart';
import '../../models/campus_gate.dart';

class AdminPredictionTrackingScreen extends StatefulWidget {
  const AdminPredictionTrackingScreen({super.key});

  @override
  State<AdminPredictionTrackingScreen> createState() => _AdminPredictionTrackingScreenState();
}

class _AdminPredictionTrackingScreenState extends State<AdminPredictionTrackingScreen> with TickerProviderStateMixin {
  String _selectedTab = 'overview';
  RainfallAdvisory? _advisoryFilter;
  String _searchQuery = '';
  DateTime? _startDate;
  DateTime? _endDate;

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
        title: const Text('Prediction Tracking'),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PredictionTrackingProvider>().loadPredictionHistory();
            },
          ),
        ],
      ),
      body: Consumer<PredictionTrackingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Column(
            children: [
              // Tab bar
              Container(
                color: Colors.grey[100],
                child: TabBar(
                  controller: TabController(
                    length: 3,
                    vsync: this,
                    initialIndex: _selectedTab == 'overview' ? 0 : 
                                 _selectedTab == 'predictions' ? 1 : 2,
                  ),
                  onTap: (index) {
                    setState(() {
                      _selectedTab = index == 0 ? 'overview' : 
                                   index == 1 ? 'predictions' : 'analytics';
                    });
                  },
                  tabs: const [
                    Tab(text: 'Overview', icon: Icon(Icons.dashboard)),
                    Tab(text: 'Predictions', icon: Icon(Icons.history)),
                    Tab(text: 'Analytics', icon: Icon(Icons.analytics)),
                  ],
                ),
              ),

              // Content based on selected tab
              Expanded(
                child: _buildTabContent(provider),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabContent(PredictionTrackingProvider provider) {
    switch (_selectedTab) {
      case 'overview':
        return _buildOverviewTab(provider);
      case 'predictions':
        return _buildPredictionsTab(provider);
      case 'analytics':
        return _buildAnalyticsTab(provider);
      default:
        return _buildOverviewTab(provider);
    }
  }

  Widget _buildOverviewTab(PredictionTrackingProvider provider) {
    final totalPredictions = provider.getTotalPredictions();
    final highRiskPredictions = provider.getHighRiskPredictions();
    final avgConfidence = provider.getAverageConfidenceLevel();
    final advisoryStats = provider.getAdvisoryStatistics();
    final gateStats = provider.getGateStatistics();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Key metrics
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  'Total Predictions',
                  totalPredictions.toString(),
                  Icons.analytics,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildMetricCard(
                  'High Risk',
                  highRiskPredictions.toString(),
                  Icons.warning,
                  Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  'Avg. Confidence',
                  '${(avgConfidence * 100).toInt()}%',
                  Icons.trending_up,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildMetricCard(
                  'Risk Rate',
                  '${totalPredictions > 0 ? (highRiskPredictions / totalPredictions * 100).toInt() : 0}%',
                  Icons.assessment,
                  Colors.orange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Advisory distribution
          _buildAdvisoryDistribution(advisoryStats),

          const SizedBox(height: 24),

          // Gate statistics
          _buildGateStatistics(gateStats),

          const SizedBox(height: 24),

          // Recent predictions
          _buildRecentPredictions(provider),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvisoryDistribution(Map<RainfallAdvisory, int> stats) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Advisory Distribution',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            ...RainfallAdvisory.values.map((advisory) {
              final count = stats[advisory] ?? 0;
              final total = stats.values.fold(0, (sum, value) => sum + value);
              final percentage = total > 0 ? (count / total * 100).toInt() : 0;
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      color: advisory.color,
                      margin: const EdgeInsets.only(right: 12),
                    ),
                    Expanded(
                      child: Text(advisory.displayName),
                    ),
                    Text(
                      '$count ($percentage%)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildGateStatistics(Map<String, int> stats) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Gate Flood Frequency',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            ...stats.entries.take(5).map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(entry.key),
                    ),
                    Text(
                      '${entry.value} times',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentPredictions(PredictionTrackingProvider provider) {
    final recentPredictions = provider.getRecentPredictions(limit: 5);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent Predictions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            ...recentPredictions.map((prediction) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      color: prediction.advisoryColor,
                      margin: const EdgeInsets.only(right: 8),
                    ),
                    Expanded(
                      child: Text(
                        '${prediction.username} - ${prediction.advisoryDisplayName}',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    Text(
                      prediction.formattedTimestamp,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPredictionsTab(PredictionTrackingProvider provider) {
    final predictions = provider.predictionHistory;

    if (predictions.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No Predictions Found',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('Prediction history will appear here.'),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: predictions.length,
      itemBuilder: (context, index) {
        final prediction = predictions[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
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
              '${prediction.username} - ${prediction.advisoryDisplayName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Prediction Date: ${prediction.formattedSelectedDate}'),
                Text('Created: ${prediction.formattedTimestamp}'),
                Text('${prediction.gatesWithFlooding}/${prediction.totalGates} gates affected'),
                Text('${(prediction.confidenceLevel * 100).toInt()}% confidence'),
              ],
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
            onTap: () => _showPredictionDetails(prediction),
          ),
        );
      },
    );
  }

  Widget _buildAnalyticsTab(PredictionTrackingProvider provider) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.analytics, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Analytics Coming Soon',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text('Advanced analytics features will be available here.'),
        ],
      ),
    );
  }

  void _showPredictionDetails(PredictionRecord prediction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Prediction Details - ${prediction.username}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('Advisory', prediction.advisoryDisplayName),
              _buildDetailRow('Timestamp', prediction.formattedTimestamp),
              _buildDetailRow('Weather', prediction.weatherCondition),
              _buildDetailRow('Climate Factor', prediction.climateFactor),
              _buildDetailRow('Confidence', '${(prediction.confidenceLevel * 100).toInt()}%'),
              _buildDetailRow('Risk Level', prediction.riskLevel),
              _buildDetailRow('Gates Affected', '${prediction.gatesWithFlooding}/${prediction.totalGates}'),
              const SizedBox(height: 16),
              const Text(
                'Gate Predictions:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...prediction.gatePredictions.entries.map((entry) {
                final gate = CampusGate.gates.firstWhere(
                  (g) => g.id == entry.key,
                  orElse: () => CampusGate.gates.first,
                );
                final level = entry.value;
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        color: level.color,
                        margin: const EdgeInsets.only(right: 8),
                      ),
                      Text('${gate.name}: ${level.displayName}'),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Predictions'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<RainfallAdvisory?>(
                value: _advisoryFilter,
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
                    _advisoryFilter = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectStartDate(),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 8),
                            Text(
                              _startDate != null
                                  ? '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}'
                                  : 'Start Date',
                              style: TextStyle(
                                color: _startDate != null ? Colors.grey[800] : Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectEndDate(),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 8),
                            Text(
                              _endDate != null
                                  ? '${_endDate!.day}/${_endDate!.month}/${_endDate!.year}'
                                  : 'End Date',
                              style: TextStyle(
                                color: _endDate != null ? Colors.grey[800] : Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _advisoryFilter = null;
                _startDate = null;
                _endDate = null;
              });
              Navigator.pop(context);
            },
            child: const Text('Clear All'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  Future<void> _selectStartDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    
    if (picked != null) {
      setState(() {
        _startDate = picked;
        if (_endDate != null && picked.isAfter(_endDate!)) {
          _endDate = null;
        }
      });
    }
  }

  Future<void> _selectEndDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? _startDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime(2020),
      lastDate: DateTime(2030),
    );
    
    if (picked != null) {
      setState(() {
        _endDate = picked;
      });
    }
  }
}
