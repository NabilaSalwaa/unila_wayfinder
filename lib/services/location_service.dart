import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService extends ChangeNotifier {
  Position? _currentPosition;
  String? _currentAddress;
  bool _isLocationServiceEnabled = false;
  double _distanceToTarget = 0;
  String? _estimatedArrivalTime;

  Position? get currentPosition => _currentPosition;
  String? get currentAddress => _currentAddress;
  bool get isLocationServiceEnabled => _isLocationServiceEnabled;
  double get distanceToTarget => _distanceToTarget;
  String? get estimatedArrivalTime => _estimatedArrivalTime;

  LocationService() {
    _checkLocationService();
  }

  Future<void> _checkLocationService() async {
    _isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!_isLocationServiceEnabled) {
      if (kDebugMode) {
        print('Location services are disabled.');
      }
    }
    notifyListeners();
  }

  Future<void> requestLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      final result = await Geolocator.requestPermission();
      if (result == LocationPermission.denied) {
        if (kDebugMode) {
          print('Location permissions are denied');
        }
      }
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      await requestLocationPermission();
      
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      _currentPosition = position;
      
      try {
        final placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          _currentAddress = '${place.locality}, ${place.administrativeArea}';
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error getting address: $e');
        }
      }
      
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting location: $e');
      }
    }
  }

  Future<void> startLocationTracking(Function(Position) onLocationUpdate) async {
    try {
      await requestLocationPermission();
      
      final locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      );
      
      Geolocator.getPositionStream(locationSettings: locationSettings)
          .listen((Position position) {
        _currentPosition = position;
        onLocationUpdate(position);
        notifyListeners();
      });
    } catch (e) {
      if (kDebugMode) {
        print('Error tracking location: $e');
      }
    }
  }

  double calculateDistance(double targetLat, double targetLng) {
    if (_currentPosition == null) return 0;
    
    final distance = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      targetLat,
      targetLng,
    );
    
    _distanceToTarget = distance / 1000; // Convert to kilometers
    notifyListeners();
    return _distanceToTarget;
  }

  String calculateETA(double targetLat, double targetLng, {double avgSpeed = 1.4}) {
    if (_currentPosition == null) return 'N/A';
    
    final distance = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      targetLat,
      targetLng,
    );
    
    final distanceKm = distance / 1000;
    final timeMinutes = (distanceKm / avgSpeed * 60).toInt();
    
    if (timeMinutes < 1) {
      _estimatedArrivalTime = 'Segera tiba';
    } else if (timeMinutes < 60) {
      _estimatedArrivalTime = '~$timeMinutes menit';
    } else {
      final hours = timeMinutes ~/ 60;
      final mins = timeMinutes % 60;
      _estimatedArrivalTime = '~${hours}j ${mins}m';
    }
    
    notifyListeners();
    return _estimatedArrivalTime ?? 'N/A';
  }
}
