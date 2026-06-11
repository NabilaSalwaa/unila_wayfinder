import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../models/location_model.dart';
import '../services/location_service.dart';

class NavigationScreen extends StatefulWidget {
  final CampusLocation destination;

  const NavigationScreen({super.key, required this.destination});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen>
    with SingleTickerProviderStateMixin {
  GoogleMapController? _mapController;
  double _heading = 0.0;
  double _arrowAngle = 0.0;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  late AnimationController _arrowController;
  late Animation<double> _arrowBounce;

  @override
  void initState() {
    super.initState();
    _arrowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    _arrowBounce = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _arrowController, curve: Curves.easeInOut),
    );
    _buildMapElements();
  }

  void _buildMapElements() {
    final dest = widget.destination;
    setState(() {
      // Destination marker
      _markers.add(
        Marker(
          markerId: const MarkerId('destination'),
          position: dest.latLng,
          infoWindow: InfoWindow(title: dest.name),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
        ),
      );
    });
  }

  void _updateRoute(LatLng userPosition) {
    final dest = widget.destination;
    setState(() {
      _polylines.clear();
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: [userPosition, dest.latLng],
          color: AppTheme.routeColor,
          width: 4,
          patterns: [PatternItem.dash(20), PatternItem.gap(10)],
        ),
      );
    });
  }

  @override
  void dispose() {
    _arrowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locationService = context.watch<LocationService>();
    final distance = locationService.distanceTo(widget.destination);
    final userPos = locationService.currentLatLng;

    if (userPos != null) {
      _updateRoute(userPos);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.destination.name,
          style: const TextStyle(fontSize: 16),
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Stack(
        children: [
          // Map
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: widget.destination.latLng,
              zoom: 17,
            ),
            markers: _markers,
            polylines: _polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            compassEnabled: true,
            zoomControlsEnabled: false,
            onMapCreated: (controller) {
              _mapController = controller;
              if (userPos != null) {
                controller.animateCamera(
                  CameraUpdate.newLatLngBounds(
                    _getBounds(userPos, widget.destination.latLng),
                    80,
                  ),
                );
              }
            },
          ),

          // Navigation overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: StreamBuilder<CompassEvent>(
              stream: FlutterCompass.events,
              builder: (context, snapshot) {
                if (snapshot.hasData && snapshot.data!.heading != null) {
                  _heading = snapshot.data!.heading!;
                  if (userPos != null) {
                    _arrowAngle = locationService.getArrowAngle(
                      widget.destination.latLng,
                    );
                  }
                }
                return _buildNavigationPanel(distance, locationService);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationPanel(
      double? distance, LocationService locationService) {
    final eta = distance != null
        ? locationService.estimateWalkingTime(distance)
        : '-';
    final distStr = distance != null
        ? locationService.formatDistance(distance)
        : '-';
    final bearing = locationService.currentLatLng != null
        ? locationService.bearingTo(widget.destination.latLng)
        : 0.0;
    final compassDir = locationService.getCompassDirection(bearing);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 16),

          // Main navigation info row
          Row(
            children: [
              // Compass arrow
              AnimatedBuilder(
                animation: _arrowBounce,
                builder: (context, child) => Transform.scale(
                  scale: _arrowBounce.value,
                  child: child,
                ),
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withOpacity(0.3),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: Transform.rotate(
                    angle: _arrowAngle * math.pi / 180,
                    child: const Icon(
                      Icons.navigation,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Menuju: ${widget.destination.shortName}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.destination.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.navigation,
                          size: 14,
                          color: AppTheme.primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Arah $compassDir',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavStat('Jarak', distStr, Icons.straighten, AppTheme.primaryColor),
              Container(width: 1, height: 40, color: Colors.grey.shade200),
              _buildNavStat('Estimasi', eta, Icons.access_time, AppTheme.secondaryColor),
              Container(width: 1, height: 40, color: Colors.grey.shade200),
              _buildNavStat(
                'Kompas',
                '${_heading.toStringAsFixed(0)}°',
                Icons.explore,
                AppTheme.accentColor,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Navigation instruction
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 16,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    distance != null && distance < 20
                        ? '✅ Anda sudah sampai di ${widget.destination.name}!'
                        : 'Ikuti panah kompas menuju arah $compassDir',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavStat(
      String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  LatLngBounds _getBounds(LatLng sw, LatLng ne) {
    final minLat = math.min(sw.latitude, ne.latitude);
    final maxLat = math.max(sw.latitude, ne.latitude);
    final minLng = math.min(sw.longitude, ne.longitude);
    final maxLng = math.max(sw.longitude, ne.longitude);
    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }
}
