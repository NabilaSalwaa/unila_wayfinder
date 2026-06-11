import 'package:flutter/foundation.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'dart:math' as math;

class CompassService extends ChangeNotifier {
  double _heading = 0;
  double _targetBearing = 0;
  String _direction = 'Utara';
  String _targetDirection = 'Utara';

  double get heading => _heading;
  double get targetBearing => _targetBearing;
  String get direction => _direction;
  String get targetDirection => _targetDirection;

  CompassService() {
    _initializeCompass();
  }

  Future<void> _initializeCompass() async {
    try {
      FlutterCompass.events?.listen((event) {
        _heading = event.heading ?? 0;
        _direction = _getCardinalDirection(_heading);
        notifyListeners();
      });
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing compass: $e');
      }
    }
  }

  String _getCardinalDirection(double heading) {
    const directions = [
      'Utara',
      'Utara Timur Laut',
      'Timur Laut',
      'Timur Barat Laut',
      'Timur',
      'Timur Tenggara',
      'Tenggara',
      'Selatan Tenggara',
      'Selatan',
      'Selatan Barat Daya',
      'Barat Daya',
      'Barat Selatan Barat Daya',
      'Barat',
      'Barat Barat Laut',
      'Barat Laut',
      'Utara Barat Laut',
      'Utara',
    ];

    final index = ((heading + 11.25) / 22.5).toInt() % 16;
    return directions[index];
  }

  void calculateBearing(double userLat, double userLng, double targetLat, double targetLng) {
    final dLng = targetLng - userLng;
    final dLat = targetLat - userLat;

    final y = math.sin(dLng * math.pi / 180) * math.cos(targetLat * math.pi / 180);
    final x = math.cos(userLat * math.pi / 180) * math.sin(targetLat * math.pi / 180) -
        math.sin(userLat * math.pi / 180) *
            math.cos(targetLat * math.pi / 180) *
            math.cos(dLng * math.pi / 180);

    var bearing = math.atan2(y, x) * 180 / math.pi;
    bearing = (bearing + 360) % 360;

    _targetBearing = bearing;
    _targetDirection = _getCardinalDirection(bearing);
    notifyListeners();
  }

  double getRelativeBearing() {
    var relative = _targetBearing - _heading;
    if (relative > 180) {
      relative -= 360;
    } else if (relative < -180) {
      relative += 360;
    }
    return relative;
  }

  String getNavigationInstruction(double distanceMeters) {
    final relative = getRelativeBearing();
    String instruction = '';

    if (distanceMeters < 10) {
      instruction = 'Anda sudah tiba di tujuan';
    } else if (relative > 45 && relative <= 135) {
      instruction = 'Belok kanan dalam ${distanceMeters.toStringAsFixed(0)} meter';
    } else if (relative > 135 || relative < -135) {
      instruction = 'Berbalik arah';
    } else if (relative >= -45 && relative < 45) {
      instruction = 'Lurus dalam ${distanceMeters.toStringAsFixed(0)} meter';
    } else if (relative >= -135 && relative < -45) {
      instruction = 'Belok kiri dalam ${distanceMeters.toStringAsFixed(0)} meter';
    }

    return instruction;
  }
}
