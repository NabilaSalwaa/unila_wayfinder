class CampusLocation {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String category;
  final String imageUrl;
  final String description;
  final String? operatingHours;
  final List<String>? facilities;

  CampusLocation({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.category,
    required this.imageUrl,
    required this.description,
    this.operatingHours,
    this.facilities,
  });

  factory CampusLocation.fromJson(Map<String, dynamic> json) {
    return CampusLocation(
      id: json['id_lokasi'] ?? '',
      name: json['nama_lokasi'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      category: json['kategori'] ?? '',
      imageUrl: json['foto'] ?? '',
      description: json['deskripsi'] ?? '',
      operatingHours: json['jam_operasional'],
      facilities: List<String>.from(json['fasilitas'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_lokasi': id,
      'nama_lokasi': name,
      'latitude': latitude,
      'longitude': longitude,
      'kategori': category,
      'foto': imageUrl,
      'deskripsi': description,
      'jam_operasional': operatingHours,
      'fasilitas': facilities,
    };
  }
}
