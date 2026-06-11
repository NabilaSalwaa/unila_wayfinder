import 'package:google_maps_flutter/google_maps_flutter.dart';

enum LocationCategory {
  faculty,
  laboratory,
  library,
  building,
  parking,
  canteen,
  worship,
  atm,
  health,
  sport,
  other,
}

extension LocationCategoryExtension on LocationCategory {
  String get displayName {
    switch (this) {
      case LocationCategory.faculty:
        return 'Fakultas';
      case LocationCategory.laboratory:
        return 'Laboratorium';
      case LocationCategory.library:
        return 'Perpustakaan';
      case LocationCategory.building:
        return 'Gedung';
      case LocationCategory.parking:
        return 'Parkir';
      case LocationCategory.canteen:
        return 'Kantin';
      case LocationCategory.worship:
        return 'Ibadah';
      case LocationCategory.atm:
        return 'ATM';
      case LocationCategory.health:
        return 'Kesehatan';
      case LocationCategory.sport:
        return 'Olahraga';
      case LocationCategory.other:
        return 'Lainnya';
    }
  }

  String get iconPath {
    switch (this) {
      case LocationCategory.faculty:
        return 'assets/icons/faculty.png';
      case LocationCategory.laboratory:
        return 'assets/icons/lab.png';
      case LocationCategory.library:
        return 'assets/icons/library.png';
      case LocationCategory.building:
        return 'assets/icons/building.png';
      case LocationCategory.parking:
        return 'assets/icons/parking.png';
      case LocationCategory.canteen:
        return 'assets/icons/canteen.png';
      case LocationCategory.worship:
        return 'assets/icons/mosque.png';
      case LocationCategory.atm:
        return 'assets/icons/atm.png';
      case LocationCategory.health:
        return 'assets/icons/health.png';
      case LocationCategory.sport:
        return 'assets/icons/sport.png';
      default:
        return 'assets/icons/location.png';
    }
  }
}

class CampusLocation {
  final String id;
  final String name;
  final String shortName;
  final LocationCategory category;
  final double latitude;
  final double longitude;
  final String description;
  final String operationalHours;
  final String imageUrl;
  bool isFavorite;

  CampusLocation({
    required this.id,
    required this.name,
    required this.shortName,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.operationalHours,
    required this.imageUrl,
    this.isFavorite = false,
  });

  LatLng get latLng => LatLng(latitude, longitude);

  factory CampusLocation.fromMap(Map<String, dynamic> map) {
    return CampusLocation(
      id: map['id_lokasi']?.toString() ?? '',
      name: map['nama_lokasi'] ?? '',
      shortName: map['short_name'] ?? '',
      category: LocationCategory.values.firstWhere(
        (e) => e.name == map['kategori'],
        orElse: () => LocationCategory.other,
      ),
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      description: map['deskripsi'] ?? '',
      operationalHours: map['jam_operasional'] ?? '',
      imageUrl: map['foto'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_lokasi': id,
      'nama_lokasi': name,
      'short_name': shortName,
      'kategori': category.name,
      'latitude': latitude,
      'longitude': longitude,
      'deskripsi': description,
      'jam_operasional': operationalHours,
      'foto': imageUrl,
    };
  }

  CampusLocation copyWith({bool? isFavorite}) {
    return CampusLocation(
      id: id,
      name: name,
      shortName: shortName,
      category: category,
      latitude: latitude,
      longitude: longitude,
      description: description,
      operationalHours: operationalHours,
      imageUrl: imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
