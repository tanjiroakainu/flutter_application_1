import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flood_advisory_provider.dart';
import '../../models/campus_gate.dart';
import '../../models/rainfall_advisory.dart';
import '../../models/flood_level.dart';
import 'gate_info_dialog.dart';

class InteractiveCampusMap extends StatelessWidget {
  const InteractiveCampusMap({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FloodAdvisoryProvider>(
      builder: (context, floodProvider, child) {
        return Container(
          width: double.infinity,
          height: 600,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Stack(
            children: [
              // Background campus map
              _buildCampusBackground(),
              
              // Estero de Balete (river)
              _buildEsteroDeBalete(),
              
              // Campus sites
              _buildStVincentSite(),
              _buildStTheresaOzanamSite(),
              _buildCardinalSantosBEDSite(),
              
              // Interactive gates
              ..._buildInteractiveGates(context, floodProvider),
              
              // Legend
              _buildLegend(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCampusBackground() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: CustomPaint(
        painter: CampusMapPainter(),
        size: Size.infinite,
      ),
    );
  }

  Widget _buildEsteroDeBalete() {
    return Positioned(
      left: 200,
      top: 50,
      child: Container(
        width: 8,
        height: 500,
        decoration: BoxDecoration(
          color: Colors.blue[300],
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  Widget _buildStVincentSite() {
    return Positioned(
      left: 20,
      top: 50,
      child: Container(
        width: 180,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.blue[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue[300]!, width: 2),
        ),
        child: Stack(
          children: [
            // Main buildings - more accurate positioning
            Positioned(
              left: 15,
              top: 15,
              child: _buildBuilding('SV Building', Colors.blue[200]!, 45, 25),
            ),
            Positioned(
              right: 15,
              top: 15,
              child: _buildBuilding('SV Covered Court', Colors.blue[200]!, 40, 25),
            ),
            Positioned(
              left: 15,
              top: 45,
              child: _buildBuilding('Gymnasium', Colors.blue[200]!, 50, 30),
            ),
            Positioned(
              right: 15,
              top: 45,
              child: _buildBuilding('SV Hall', Colors.blue[200]!, 40, 25),
            ),
            // Jubilee Statue
            Positioned(
              left: 80,
              top: 80,
              child: _buildLandmark('Jubilee Statue', Colors.blue[300]!),
            ),
            // SV Canteen
            Positioned(
              left: 15,
              top: 100,
              child: _buildBuilding('SV Canteen', Colors.blue[200]!, 40, 25),
            ),
            // St. Vincent Church - larger and more prominent
            Positioned(
              left: 5,
              bottom: 40,
              child: _buildBuilding('St. Vincent Church', Colors.blue[300]!, 60, 35),
            ),
            // Marian Center
            Positioned(
              right: 15,
              bottom: 40,
              child: _buildBuilding('Marian Center', Colors.blue[200]!, 40, 25),
            ),
            // Site label
            Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'ST. VINCENT (SV) SITE',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                    fontSize: 10,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStTheresaOzanamSite() {
    return Positioned(
      left: 20,
      top: 300,
      child: Container(
        width: 180,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.green[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green[300]!, width: 2),
        ),
        child: Stack(
          children: [
            // ST Buildings
            Positioned(
              left: 15,
              top: 15,
              child: _buildBuilding('ST Building', Colors.green[200]!, 45, 25),
            ),
            Positioned(
              right: 15,
              top: 15,
              child: _buildBuilding('Theater/Art Gallery', Colors.green[200]!, 50, 25),
            ),
            // OZ Buildings
            Positioned(
              left: 15,
              top: 50,
              child: _buildBuilding('OZ Canteen', Colors.green[200]!, 40, 25),
            ),
            Positioned(
              right: 15,
              top: 50,
              child: _buildBuilding('LM Building', Colors.green[200]!, 40, 25),
            ),
            // OZ Building
            Positioned(
              left: 15,
              top: 85,
              child: _buildBuilding('OZ Building', Colors.green[200]!, 45, 25),
            ),
            // Laboratories
            Positioned(
              right: 15,
              top: 85,
              child: _buildBuilding('Chem Eng Labs', Colors.green[300]!, 50, 25),
            ),
            Positioned(
              left: 15,
              bottom: 50,
              child: _buildBuilding('Chemistry Lab', Colors.green[300]!, 45, 25),
            ),
            // Pedro Building
            Positioned(
              right: 15,
              bottom: 50,
              child: _buildBuilding('Pedro Building', Colors.green[200]!, 40, 25),
            ),
            // Site label
            Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'ST. THERESA (ST) / OZANAM (OZ) SITES',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green[800],
                    fontSize: 9,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardinalSantosBEDSite() {
    return Positioned(
      left: 220,
      top: 300,
      child: Container(
        width: 180,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.red[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.red[300]!, width: 2),
        ),
        child: Stack(
          children: [
            // CS Buildings
            Positioned(
              left: 15,
              top: 15,
              child: _buildBuilding('CS Building', Colors.red[200]!, 45, 25),
            ),
            Positioned(
              right: 15,
              top: 15,
              child: _buildBuilding('CS Annex 2', Colors.red[200]!, 40, 25),
            ),
            // Garden Cafe / Falcon Radio
            Positioned(
              left: 15,
              top: 50,
              child: _buildBuilding('Garden Cafe', Colors.red[300]!, 50, 25),
            ),
            Positioned(
              right: 15,
              top: 50,
              child: _buildBuilding('CS Annex 1', Colors.red[200]!, 40, 25),
            ),
            // BED Buildings
            Positioned(
              left: 15,
              top: 85,
              child: _buildBuilding('JP Building', Colors.red[200]!, 40, 25),
            ),
            Positioned(
              right: 15,
              top: 85,
              child: _buildBuilding('FRC Building', Colors.red[200]!, 40, 25),
            ),
            // Computer Laboratory
            Positioned(
              left: 15,
              bottom: 50,
              child: _buildBuilding('Computer Lab', Colors.red[300]!, 50, 25),
            ),
            // Site label
            Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'CARDINAL SANTOS (CS) / BED SITE',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red[800],
                    fontSize: 9,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildInteractiveGates(BuildContext context, FloodAdvisoryProvider floodProvider) {
    return CampusGate.gates.map((gate) {
      return Positioned(
        left: gate.position.dx,
        top: gate.position.dy,
        child: GestureDetector(
          onTap: () => _showGateInfo(context, gate, floodProvider),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: _getGateColor(gate, floodProvider),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.location_on,
              color: Colors.white,
              size: 12,
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildLegend() {
    return Positioned(
      right: 10,
      top: 10,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'FLOOD LEVELS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 8),
            _buildLegendItem('No Flooding', FloodLevel.noFlooding.color),
            _buildLegendItem('Gutter Deep', FloodLevel.gutterDeep.color),
            _buildLegendItem('Half-Tire', FloodLevel.halfTire.color),
            _buildLegendItem('Knee Level', FloodLevel.kneeLevel.color),
            _buildLegendItem('Tire Deep', FloodLevel.tireDeep.color),
            SizedBox(height: 8),
            Text(
              'Click gates for details',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildBuilding(String name, Color color, [double width = 50, double height = 30]) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey[400]!, width: 1),
      ),
      child: Center(
        child: Text(
          name,
          style: TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildLandmark(String name, Color color) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[400]!, width: 1),
      ),
      child: Center(
        child: Text(
          name,
          style: TextStyle(
            fontSize: 6,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Color _getGateColor(CampusGate gate, FloodAdvisoryProvider floodProvider) {
    if (!floodProvider.isAdvisorySelected) {
      return Colors.grey[400]!;
    }

    // Get flood level for this gate based on selected advisory
    final floodLevel = _getFloodLevelForGate(gate, floodProvider.selectedAdvisory!);
    
    // Use the flood level's own color from the model
    return floodLevel.color;
  }

  FloodLevel _getFloodLevelForGate(CampusGate gate, RainfallAdvisory advisory) {
    // Use the actual flood level predictions from the gate model
    return gate.getFloodLevel(advisory);
  }

  void _showGateInfo(BuildContext context, CampusGate gate, FloodAdvisoryProvider floodProvider) {
    if (!floodProvider.isAdvisorySelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a rainfall advisory first'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => GateInfoDialog(
        gate: gate,
        floodLevel: _getFloodLevelForGate(gate, floodProvider.selectedAdvisory!),
        advisory: floodProvider.selectedAdvisory!,
      ),
    );
  }
}

class CampusMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw streets with more accurate positioning
    // San Marcelino Street (horizontal line in middle)
    canvas.drawLine(
      Offset(0, size.height * 0.4),
      Offset(size.width, size.height * 0.4),
      paint,
    );

    // Romualdez Street (bottom horizontal line)
    canvas.drawLine(
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.5, size.height * 0.8),
      paint,
    );

    // Zobel Street (right vertical line)
    canvas.drawLine(
      Offset(size.width * 0.8, size.height * 0.4),
      Offset(size.width * 0.8, size.height),
      paint,
    );

    // Falcon Walkway (left vertical line)
    canvas.drawLine(
      Offset(size.width * 0.1, 0),
      Offset(size.width * 0.1, size.height * 0.4),
      paint,
    );

    // Draw Estero de Balete (river) - more accurate curved line
    final riverPaint = Paint()
      ..color = Colors.blue[300]!
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final riverPath = Path();
    riverPath.moveTo(size.width * 0.5, size.height * 0.05);
    riverPath.quadraticBezierTo(
      size.width * 0.52, size.height * 0.2,
      size.width * 0.51, size.height * 0.35,
    );
    riverPath.quadraticBezierTo(
      size.width * 0.49, size.height * 0.5,
      size.width * 0.51, size.height * 0.65,
    );
    riverPath.quadraticBezierTo(
      size.width * 0.49, size.height * 0.8,
      size.width * 0.5, size.height * 0.95,
    );
    canvas.drawPath(riverPath, riverPaint);

    // Draw bridge across Estero de Balete
    final bridgePaint = Paint()
      ..color = Colors.brown[400]!
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    
    canvas.drawLine(
      Offset(size.width * 0.48, size.height * 0.5),
      Offset(size.width * 0.52, size.height * 0.5),
      bridgePaint,
    );

    // Draw street labels with better positioning
    _drawText(canvas, 'SAN MARCELINO STREET', 
      Offset(size.width * 0.3, size.height * 0.38), Colors.grey[600]!);
    _drawText(canvas, 'ROMUALDEZ STREET', 
      Offset(size.width * 0.1, size.height * 0.78), Colors.grey[600]!);
    _drawText(canvas, 'ZOBEL STREET', 
      Offset(size.width * 0.82, size.height * 0.6), Colors.grey[600]!);
    _drawText(canvas, 'FALCON WALKWAY', 
      Offset(size.width * 0.02, size.height * 0.2), Colors.grey[600]!);
    _drawText(canvas, 'ESTERO DE BALETE', 
      Offset(size.width * 0.52, size.height * 0.3), Colors.blue[600]!);

    // Draw campus area labels with more accurate positioning
    // St. Vincent Site areas
    _drawText(canvas, 'CHURCH GARDEN', 
      Offset(size.width * 0.15, size.height * 0.15), Colors.blue[500]!);
    _drawText(canvas, 'PARKING', 
      Offset(size.width * 0.15, size.height * 0.25), Colors.blue[500]!);
    _drawText(canvas, 'QUADRANGLE', 
      Offset(size.width * 0.15, size.height * 0.35), Colors.blue[500]!);
    
    // St. Theresa/Ozanam Sites areas
    _drawText(canvas, 'IMMACULATE MEDAL GARDEN', 
      Offset(size.width * 0.15, size.height * 0.45), Colors.green[500]!);
    _drawText(canvas, 'BOTANICAL GARDEN', 
      Offset(size.width * 0.15, size.height * 0.55), Colors.green[500]!);
    _drawText(canvas, 'PARKING', 
      Offset(size.width * 0.15, size.height * 0.65), Colors.green[500]!);
    
    // Cardinal Santos/BED Site areas
    _drawText(canvas, 'COMMERCIAL AREA', 
      Offset(size.width * 0.55, size.height * 0.45), Colors.red[500]!);
    _drawText(canvas, 'RESIDENTIAL AREA', 
      Offset(size.width * 0.55, size.height * 0.55), Colors.red[500]!);
    _drawText(canvas, 'QUADRANGLE', 
      Offset(size.width * 0.55, size.height * 0.65), Colors.red[500]!);

    // Draw property boundary
    final boundaryPaint = Paint()
      ..color = Colors.grey[400]!
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    
    final boundaryPath = Path();
    boundaryPath.moveTo(size.width * 0.05, size.height * 0.05);
    boundaryPath.lineTo(size.width * 0.95, size.height * 0.05);
    boundaryPath.lineTo(size.width * 0.95, size.height * 0.95);
    boundaryPath.lineTo(size.width * 0.05, size.height * 0.95);
    boundaryPath.close();
    canvas.drawPath(boundaryPath, boundaryPaint);

    // Draw property label
    _drawText(canvas, 'ADAMSON UNIVERSITY PROPERTY', 
      Offset(size.width * 0.3, size.height * 0.02), Colors.grey[500]!);
  }

  void _drawText(Canvas canvas, String text, Offset offset, Color color) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: 8,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

