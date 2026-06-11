import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../services/location_service.dart';

class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  State<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen>
    with SingleTickerProviderStateMixin {
  double _heading = 0.0;
  bool _hasPermission = false;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _checkPermission();
  }

  void _checkPermission() async {
    // In production, check actual sensor permission
    setState(() => _hasPermission = true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locationService = context.watch<LocationService>();

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        title: const Text(
          'Kompas Digital',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<CompassEvent>(
        stream: FlutterCompass.events,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _buildPermissionError();
          }

          if (!snapshot.hasData || snapshot.data!.heading == null) {
            return _buildLoading();
          }

          final event = snapshot.data!;
          _heading = event.heading!;
          
          // Update location service
          WidgetsBinding.instance.addPostFrameCallback((_) {
            locationService.updateHeading(_heading);
          });

          return _buildCompass(_heading, locationService);
        },
      ),
    );
  }

  Widget _buildCompass(double heading, LocationService locationService) {
    final direction = locationService.getCompassDirection(heading);

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Heading display
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.explore, color: AppTheme.accentColor, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      '${heading.toStringAsFixed(1)}°',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.accentColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        direction,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.accentColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Main Compass Widget
              Stack(
                alignment: Alignment.center,
                children: [
                  // Outer ring
                  AnimatedBuilder(
                    animation: _pulseAnim,
                    builder: (context, child) => Container(
                      width: 280 * _pulseAnim.value,
                      height: 280 * _pulseAnim.value,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.primaryColor.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                    ),
                  ),

                  // Middle ring
                  Container(
                    width: 260,
                    height: 260,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF1A2B3C),
                      border: Border.all(
                        color: AppTheme.accentColor.withOpacity(0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.4),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),

                  // Rotating compass rose
                  Transform.rotate(
                    angle: -heading * math.pi / 180,
                    child: SizedBox(
                      width: 240,
                      height: 240,
                      child: CustomPaint(
                        painter: CompassRosePainter(),
                      ),
                    ),
                  ),

                  // Fixed compass needle
                  SizedBox(
                    width: 240,
                    height: 240,
                    child: CustomPaint(
                      painter: CompassNeedlePainter(),
                    ),
                  ),

                  // Center dot
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Cardinal directions display
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildDirectionCard('N', '0°', heading >= 337.5 || heading < 22.5),
                  _buildDirectionCard('E', '90°', heading >= 67.5 && heading < 112.5),
                  _buildDirectionCard('S', '180°', heading >= 157.5 && heading < 202.5),
                  _buildDirectionCard('W', '270°', heading >= 247.5 && heading < 292.5),
                ],
              ),

              const SizedBox(height: 24),

              // GPS & Sensor Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Data Sensor',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSensorData(
                          'Kompas',
                          '${heading.toStringAsFixed(1)}°',
                          Icons.explore,
                        ),
                        _buildSensorData(
                          'Arah',
                          direction,
                          Icons.navigation,
                        ),
                        _buildSensorData(
                          'GPS',
                          locationService.currentPosition != null
                              ? 'Aktif'
                              : 'Tidak Aktif',
                          Icons.gps_fixed,
                        ),
                      ],
                    ),
                    if (locationService.currentPosition != null) ...[
                      const SizedBox(height: 12),
                      const Divider(color: Colors.white24),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildSensorData(
                            'Latitude',
                            locationService.currentPosition!.latitude
                                .toStringAsFixed(6),
                            Icons.south,
                          ),
                          _buildSensorData(
                            'Longitude',
                            locationService.currentPosition!.longitude
                                .toStringAsFixed(6),
                            Icons.east,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDirectionCard(String direction, String degree, bool isActive) {
    return Container(
      width: 68,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isActive
            ? AppTheme.accentColor.withOpacity(0.2)
            : Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive
              ? AppTheme.accentColor.withOpacity(0.5)
              : Colors.white.withOpacity(0.1),
          width: isActive ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            direction,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: isActive ? AppTheme.accentColor : Colors.white60,
            ),
          ),
          Text(
            degree,
            style: TextStyle(
              fontSize: 11,
              color: isActive
                  ? AppTheme.accentColor.withOpacity(0.8)
                  : Colors.white38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSensorData(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.accentColor.withOpacity(0.8), size: 16),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildPermissionError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.explore_off, size: 60, color: Colors.white38),
          const SizedBox(height: 16),
          const Text(
            'Izin sensor kompas diperlukan',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _checkPermission,
            child: const Text('Berikan Izin'),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppTheme.accentColor),
          SizedBox(height: 16),
          Text(
            'Menginisialisasi sensor kompas...',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class CompassRosePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw tick marks
    final tickPaint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final majorTickPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 360; i += 5) {
      final angle = i * math.pi / 180;
      final isMajor = i % 45 == 0;
      final isCardinal = i % 90 == 0;
      final innerRadius = isCardinal
          ? radius * 0.72
          : isMajor
              ? radius * 0.78
              : radius * 0.85;
      final outerRadius = radius * 0.92;

      final start = Offset(
        center.dx + innerRadius * math.sin(angle),
        center.dy - innerRadius * math.cos(angle),
      );
      final end = Offset(
        center.dx + outerRadius * math.sin(angle),
        center.dy - outerRadius * math.cos(angle),
      );
      canvas.drawLine(start, end, isCardinal ? majorTickPaint : tickPaint);
    }

    // Draw cardinal direction letters
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    const cardinals = ['N', 'E', 'S', 'W'];
    const colors = [
      Colors.red,
      Colors.white,
      Colors.white,
      Colors.white,
    ];

    for (int i = 0; i < 4; i++) {
      final angle = i * math.pi / 2;
      final textRadius = radius * 0.6;
      final x = center.dx + textRadius * math.sin(angle);
      final y = center.dy - textRadius * math.cos(angle);

      textPainter.text = TextSpan(
        text: cardinals[i],
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: colors[i],
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CompassNeedlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // North needle (red)
    final northPaint = Paint()
      ..color = AppTheme.compassNeedle
      ..style = PaintingStyle.fill;

    final northPath = Path()
      ..moveTo(center.dx, center.dy - radius * 0.55)
      ..lineTo(center.dx - 8, center.dy)
      ..lineTo(center.dx + 8, center.dy)
      ..close();
    canvas.drawPath(northPath, northPaint);

    // South needle (white)
    final southPaint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final southPath = Path()
      ..moveTo(center.dx, center.dy + radius * 0.55)
      ..lineTo(center.dx - 8, center.dy)
      ..lineTo(center.dx + 8, center.dy)
      ..close();
    canvas.drawPath(southPath, southPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
