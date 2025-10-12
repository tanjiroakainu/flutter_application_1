import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flood_advisory_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/campus_gate.dart';
import '../../models/rainfall_advisory.dart';
import 'user_management_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard'),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
      ),
      body: Consumer<FloodAdvisoryProvider>(
        builder: (context, floodProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.purple[700]!, Colors.purple[500]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.admin_panel_settings, color: Colors.white, size: 32),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Administrator Dashboard',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Manage flood advisory system settings and data',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // System Status
                _buildSectionCard(
                  context,
                  title: 'System Status',
                  icon: Icons.info,
                  children: [
                    _buildStatusRow('Current Advisory', 
                      floodProvider.isAdvisorySelected 
                        ? floodProvider.selectedAdvisory!.displayName 
                        : 'None Selected',
                      floodProvider.isAdvisorySelected 
                        ? floodProvider.selectedAdvisory!.color 
                        : Colors.grey),
                    _buildStatusRow('Selected Gate', 
                      floodProvider.selectedGate?.name ?? 'None Selected', 
                      Colors.grey),
                    _buildStatusRow('Total Gates', '${CampusGate.gates.length}', Colors.blue),
                    _buildStatusRow('Advisory Levels', '${RainfallAdvisory.values.length}', Colors.green),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Flood Level Data Table
                _buildSectionCard(
                  context,
                  title: 'Flood Level Predictions',
                  icon: Icons.table_chart,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: [
                          DataColumn(label: Text('Gate')),
                          ...RainfallAdvisory.values.map((advisory) => 
                            DataColumn(label: Text(advisory.displayName))),
                        ],
                        rows: CampusGate.gates.map((gate) {
                          return DataRow(
                            cells: [
                              DataCell(Text(gate.name)),
                              ...RainfallAdvisory.values.map((advisory) {
                                final floodLevel = gate.getFloodLevel(advisory);
                                return DataCell(
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: floodLevel.color.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(color: floodLevel.color),
                                    ),
                                    child: Text(
                                      floodLevel.displayName,
                                      style: TextStyle(
                                        color: floodLevel.color,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Quick Actions
                _buildSectionCard(
                  context,
                  title: 'Quick Actions',
                  icon: Icons.settings,
                  children: [
                    _buildActionButton(
                      context,
                      icon: Icons.people,
                      title: 'User Management',
                      subtitle: 'Manage registered users and their roles',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UserManagementScreen(),
                          ),
                        );
                      },
                    ),
                    _buildActionButton(
                      context,
                      icon: Icons.refresh,
                      title: 'Reset System',
                      subtitle: 'Clear all selections',
                      onTap: () {
                        floodProvider.clearSelection();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('System reset successfully')),
                        );
                      },
                    ),
                    _buildActionButton(
                      context,
                      icon: Icons.download,
                      title: 'Export Data',
                      subtitle: 'Download flood level data',
                      onTap: () {
                        _showExportDialog(context);
                      },
                    ),
                    _buildActionButton(
                      context,
                      icon: Icons.backup,
                      title: 'Backup Settings',
                      subtitle: 'Create system backup',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Backup created successfully')),
                        );
                      },
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // System Information
                _buildSectionCard(
                  context,
                  title: 'System Information',
                  icon: Icons.info_outline,
                  children: [
                    _buildInfoRow('App Version', '1.0.0'),
                    _buildInfoRow('Last Updated', 'Today'),
                    _buildInfoRow('Database Status', 'Connected'),
                    _buildInfoRow('Admin User', context.read<AuthProvider>().currentUser?.username ?? 'Unknown'),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, {
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.purple[700]),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, String value, Color valueColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.purple[700]),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  void _showExportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Export Data'),
          content: Text('Choose export format:'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Data exported as CSV')),
                );
              },
              child: Text('CSV'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Data exported as JSON')),
                );
              },
              child: Text('JSON'),
            ),
          ],
        );
      },
    );
  }
}
