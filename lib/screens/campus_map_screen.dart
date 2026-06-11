import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../constants/app_theme.dart';
import '../constants/campus_locations.dart';
import '../models/location_model.dart';
import '../services/location_service.dart';
import 'location_detail_screen.dart';

class CampusMapScreen extends StatefulWidget {
  const CampusMapScreen({super.key});

  @override
  State<CampusMapScreen> createState() => _CampusMapScreenState();
}

class _CampusMapScreenState extends State<CampusMapScreen> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};
  CampusLocation? _selectedLocation;
  bool _mapReady = false;

  static const CameraPosition _unilaPosition = CameraPosition(
    target: LatLng(CampusLocations.unilaLat, CampusLocations.unilaLng),
    zoom: 16.0,
  );

  @override
  void initState() {
    super.initState();
    _buildMarkers();
  }

  void _buildMarkers() {
    final locations = CampusLocations.getAllLocations();
    setState(() {
      _markers.clear();
      for (final loc in locations) {
        _markers.add(
          Marker(
            markerId: MarkerId(loc.id),
            position: loc.latLng,
            infoWindow: InfoWindow(
              title: loc.name,
              snippet: loc.category.displayName,
              onTap: () => _onMarkerTap(loc),
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              _getMarkerHue(loc.category),
            ),
            onTap: () => _onMarkerTap(loc),
          ),
        );
      }
    });
  }

  double _getMarkerHue(LocationCategory category) {
    switch (category) {
      case LocationCategory.faculty:
        return BitmapDescriptor.hueBlue;
      case LocationCategory.laboratory:
        return BitmapDescriptor.hueCyan;
      case LocationCategory.library:
        return BitmapDescriptor.hueViolet;
      case LocationCategory.building:
        return BitmapDescriptor.hueAzure;
      case LocationCategory.parking:
        return BitmapDescriptor.hueOrange;
      case LocationCategory.canteen:
        return BitmapDescriptor.hueYellow;
      case LocationCategory.worship:
        return BitmapDescriptor.hueGreen;
      case LocationCategory.atm:
        return BitmapDescriptor.hueRose;
      case LocationCategory.health:
        return BitmapDescriptor.hueRed;
      default:
        return BitmapDescriptor.hueMagenta;
    }
  }

  void _onMarkerTap(CampusLocation location) {
    setState(() => _selectedLocation = location);
    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(location.latLng, 18),
    );
  }

  void _goToMyLocation() {
    final locationService = context.read<LocationService>();
    if (locationService.currentLatLng != null) {
      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(locationService.currentLatLng!, 17),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final locationService = context.watch<LocationService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta Kampus UNILA'),
        actions: [
          IconButton(
            icon: const Icon(Icons.layers_outlined),
            onPressed: () => _showLayerOptions(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: _unilaPosition,
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: true,
            zoomControlsEnabled: false,
            onMapCreated: (controller) {
              _mapController = controller;
              setState(() => _mapReady = true);
            },
            onTap: (_) => setState(() => _selectedLocation = null),
          ),

          // Selected location card
          if (_selectedLocation != null)
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: _buildSelectedCard(_selectedLocation!, locationService),
            ),

          // FAB - My location
          Positioned(
            right: 16,
            bottom: _selectedLocation != null ? 180 : 80,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'compass',
                  backgroundColor: Colors.white,
                  onPressed: () => _goToUnila(),
                  child: const Icon(
                    Icons.school,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'location',
                  backgroundColor: Colors.white,
                  onPressed: _goToMyLocation,
                  child: const Icon(
                    Icons.my_location,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          // GPS info overlay
          if (locationService.currentPosition != null)
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.gps_fixed,
                      size: 14,
                      color: AppTheme.secondaryColor,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'GPS: ${locationService.currentPosition!.latitude.toStringAsFixed(4)}, '
                      '${locationService.currentPosition!.longitude.toStringAsFixed(4)}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Legend
          Positioned(
            top: 16,
            right: 16,
            child: GestureDetector(
              onTap: () => _showLegend(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.info_outline, size: 14, color: AppTheme.primaryColor),
                    SizedBox(width: 4),
                    Text(
                      'Legenda',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedCard(
      CampusLocation location, LocationService locationService) {
    final distance = locationService.distanceTo(location);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.place,
              color: AppTheme.primaryColor,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  location.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        location.category.displayName,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppTheme.secondaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (distance != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        locationService.formatDistance(distance),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      LocationDetailScreen(location: location),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              textStyle: const TextStyle(fontSize: 12),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Detail'),
          ),
        ],
      ),
    );
  }

  void _goToUnila() {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(_unilaPosition),
    );
  }

  void _showLayerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Lokasi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: LocationCategory.values.map((cat) {
                return FilterChip(
                  label: Text(cat.displayName),
                  selected: true,
                  onSelected: (_) {},
                  selectedColor: AppTheme.primaryColor.withOpacity(0.15),
                  labelStyle: const TextStyle(fontSize: 12),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _showLegend(BuildContext context) {
    final items = [
      {'color': Colors.blue, 'label': 'Fakultas'},
      {'color': Colors.cyan, 'label': 'Laboratorium'},
      {'color': Colors.purple, 'label': 'Perpustakaan'},
      {'color': Colors.orange, 'label': 'Parkir'},
      {'color': Colors.yellow.shade700, 'label': 'Kantin'},
      {'color': Colors.green, 'label': 'Ibadah'},
      {'color': Colors.red, 'label': 'Kesehatan'},
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Legenda Marker',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: items.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: item['color'] as Color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Text(item['label'] as String),
              ],
            ),
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}
