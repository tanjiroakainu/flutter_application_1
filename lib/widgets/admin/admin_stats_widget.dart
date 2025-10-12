import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flood_advisory_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/user.dart';

class AdminStatsWidget extends StatelessWidget {
  const AdminStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, FloodAdvisoryProvider>(
      builder: (context, authProvider, floodProvider, child) {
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
                Text(
                  'System Statistics',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        'Total Users',
                        '${authProvider.getTotalUsers()}',
                        Icons.people,
                        Colors.blue,
                      ),
                    ),
                    Expanded(
                      child: _buildStatItem(
                        'Regular Users',
                        '${authProvider.getUsersCountByRole(UserRole.user)}',
                        Icons.person,
                        Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        'Admin Users',
                        '${authProvider.getUsersCountByRole(UserRole.admin)}',
                        Icons.admin_panel_settings,
                        Colors.purple,
                      ),
                    ),
                    Expanded(
                      child: _buildStatItem(
                        'Current Advisory',
                        floodProvider.isAdvisorySelected
                            ? floodProvider.selectedAdvisory!.displayName
                            : 'None',
                        Icons.info,
                        floodProvider.isAdvisorySelected
                            ? floodProvider.selectedAdvisory!.color
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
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
            fontSize: 16,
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
}
