import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flood_advisory_provider.dart';
import '../../models/campus_gate.dart';

class CampusMapWidget extends StatelessWidget {
  const CampusMapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FloodAdvisoryProvider>(
      builder: (context, floodProvider, child) {
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            children: [
              // Map background placeholder
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.map,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Adamson University Campus Map',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Interactive gate markers will be displayed here',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
              
              // Gate markers
              ...CampusGate.gates.map((gate) {
                final floodLevel = floodProvider.isAdvisorySelected
                    ? gate.getFloodLevel(floodProvider.selectedAdvisory!)
                    : null;
                
                return Positioned(
                  left: MediaQuery.of(context).size.width * gate.position.dx - 20,
                  top: MediaQuery.of(context).size.height * gate.position.dy - 20,
                  child: GestureDetector(
                    onTap: () {
                      floodProvider.selectGate(gate);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: floodLevel?.color ?? Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}
