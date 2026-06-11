import '../models/location_model.dart';

class CampusLocations {
  static const double unilaLat = -5.3640;
  static const double unilaLng = 105.2444;

  static List<CampusLocation> getAllLocations() {
    return [
      // Fakultas
      CampusLocation(
        id: 'ft_001',
        name: 'Fakultas Teknik',
        category: LocationCategory.faculty,
        latitude: -5.3628,
        longitude: 105.2432,
        description: 'Fakultas Teknik Universitas Lampung dengan program studi Teknik Sipil, Teknik Mesin, Teknik Elektro, Teknik Kimia, dan Teknik Informatika.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/fakultas_teknik.jpg',
        shortName: 'FT',
      ),
      CampusLocation(
        id: 'fp_001',
        name: 'Fakultas Pertanian',
        category: LocationCategory.faculty,
        latitude: -5.3645,
        longitude: 105.2455,
        description: 'Fakultas Pertanian UNILA dengan program studi Agronomi, Ilmu Tanah, Teknik Pertanian, dan Peternakan.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/fakultas_pertanian.jpg',
        shortName: 'FP',
      ),
      CampusLocation(
        id: 'fk_001',
        name: 'Fakultas Kedokteran',
        category: LocationCategory.faculty,
        latitude: -5.3638,
        longitude: 105.2461,
        description: 'Fakultas Kedokteran UNILA, tempat pendidikan dokter dan tenaga kesehatan profesional.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/fakultas_kedokteran.jpg',
        shortName: 'FK',
      ),
      CampusLocation(
        id: 'fisip_001',
        name: 'Fakultas ISIP',
        category: LocationCategory.faculty,
        latitude: -5.3650,
        longitude: 105.2440,
        description: 'Fakultas Ilmu Sosial dan Ilmu Politik UNILA dengan program studi Sosiologi, Ilmu Komunikasi, dan Hubungan Internasional.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/fisip.jpg',
        shortName: 'FISIP',
      ),
      CampusLocation(
        id: 'feb_001',
        name: 'Fakultas Ekonomi dan Bisnis',
        category: LocationCategory.faculty,
        latitude: -5.3620,
        longitude: 105.2448,
        description: 'Fakultas Ekonomi dan Bisnis UNILA dengan program studi Manajemen, Akuntansi, dan Ekonomi Pembangunan.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/feb.jpg',
        shortName: 'FEB',
      ),
      CampusLocation(
        id: 'fmipa_001',
        name: 'Fakultas MIPA',
        category: LocationCategory.faculty,
        latitude: -5.3655,
        longitude: 105.2468,
        description: 'Fakultas Matematika dan Ilmu Pengetahuan Alam UNILA dengan program studi Matematika, Fisika, Kimia, Biologi, dan Ilmu Komputer.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/fmipa.jpg',
        shortName: 'FMIPA',
      ),

      // Gedung & Fasilitas Akademik
      CampusLocation(
        id: 'perpus_001',
        name: 'Perpustakaan Pusat UNILA',
        category: LocationCategory.library,
        latitude: -5.3635,
        longitude: 105.2450,
        description: 'Perpustakaan pusat UNILA dengan koleksi lebih dari 100.000 buku dan akses jurnal digital internasional.',
        operationalHours: 'Senin - Jumat: 08.00 - 20.00\nSabtu: 08.00 - 16.00',
        imageUrl: 'assets/images/perpustakaan.jpg',
        shortName: 'Perpustakaan',
      ),
      CampusLocation(
        id: 'lab_komputer_001',
        name: 'Lab Komputer PSTI',
        category: LocationCategory.laboratory,
        latitude: -5.3630,
        longitude: 105.2435,
        description: 'Laboratorium Komputer Program Studi Teknik Informatika dengan fasilitas komputer terkini dan jaringan internet berkecepatan tinggi.',
        operationalHours: 'Senin - Jumat: 08.00 - 17.00',
        imageUrl: 'assets/images/lab_komputer.jpg',
        shortName: 'Lab PSTI',
      ),
      CampusLocation(
        id: 'gsg_001',
        name: 'Gedung Serba Guna',
        category: LocationCategory.building,
        latitude: -5.3625,
        longitude: 105.2442,
        description: 'Gedung Serba Guna UNILA untuk kegiatan wisuda, seminar, dan acara besar kampus dengan kapasitas 2.000 orang.',
        operationalHours: 'Sesuai Jadwal Kegiatan',
        imageUrl: 'assets/images/gsg.jpg',
        shortName: 'GSG',
      ),
      CampusLocation(
        id: 'rektorat_001',
        name: 'Gedung Rektorat',
        category: LocationCategory.building,
        latitude: -5.3632,
        longitude: 105.2445,
        description: 'Gedung Rektorat Universitas Lampung, pusat administrasi dan kepemimpinan kampus.',
        operationalHours: 'Senin - Jumat: 07.30 - 16.00',
        imageUrl: 'assets/images/rektorat.jpg',
        shortName: 'Rektorat',
      ),

      // Fasilitas Umum
      CampusLocation(
        id: 'masjid_001',
        name: 'Masjid Al-Wasi\' UNILA',
        category: LocationCategory.worship,
        latitude: -5.3642,
        longitude: 105.2443,
        description: 'Masjid kampus UNILA yang representatif untuk kegiatan ibadah dan keagamaan civitas akademika.',
        operationalHours: 'Setiap Hari: 05.00 - 22.00',
        imageUrl: 'assets/images/masjid.jpg',
        shortName: 'Masjid',
      ),
      CampusLocation(
        id: 'parkir_ft',
        name: 'Area Parkir Teknik',
        category: LocationCategory.parking,
        latitude: -5.3626,
        longitude: 105.2430,
        description: 'Area parkir utama Fakultas Teknik dengan kapasitas 200 kendaraan roda dua dan 50 kendaraan roda empat.',
        operationalHours: 'Senin - Jumat: 07.00 - 18.00',
        imageUrl: 'assets/images/parkir.jpg',
        shortName: 'Parkir FT',
      ),
      CampusLocation(
        id: 'kantin_pusat',
        name: 'Kantin Pusat UNILA',
        category: LocationCategory.canteen,
        latitude: -5.3640,
        longitude: 105.2448,
        description: 'Kantin pusat kampus dengan berbagai pilihan makanan dan minuman dengan harga terjangkau untuk mahasiswa.',
        operationalHours: 'Senin - Jumat: 07.00 - 17.00',
        imageUrl: 'assets/images/kantin.jpg',
        shortName: 'Kantin',
      ),
      CampusLocation(
        id: 'atm_center',
        name: 'ATM Center UNILA',
        category: LocationCategory.atm,
        latitude: -5.3633,
        longitude: 105.2447,
        description: 'Pusat ATM kampus dengan mesin ATM dari berbagai bank termasuk BNI, BRI, Mandiri, dan BCA.',
        operationalHours: '24 Jam',
        imageUrl: 'assets/images/atm.jpg',
        shortName: 'ATM',
      ),
      CampusLocation(
        id: 'uks_001',
        name: 'Poliklinik UNILA',
        category: LocationCategory.health,
        latitude: -5.3637,
        longitude: 105.2440,
        description: 'Poliklinik kampus yang menyediakan layanan kesehatan dasar bagi mahasiswa dan civitas akademika UNILA.',
        operationalHours: 'Senin - Jumat: 08.00 - 16.00',
        imageUrl: 'assets/images/poliklinik.jpg',
        shortName: 'Poliklinik',
      ),
      CampusLocation(
        id: 'lapangan_001',
        name: 'Lapangan Olahraga',
        category: LocationCategory.sport,
        latitude: -5.3648,
        longitude: 105.2452,
        description: 'Fasilitas olahraga kampus meliputi lapangan sepak bola, basket, voli, dan tenis.',
        operationalHours: 'Setiap Hari: 06.00 - 21.00',
        imageUrl: 'assets/images/lapangan.jpg',
        shortName: 'Lapangan',
      ),
    ];
  }

  static List<CampusLocation> getByCategory(LocationCategory category) {
    return getAllLocations().where((l) => l.category == category).toList();
  }

  static List<CampusLocation> getNearbyFacilities() {
    return getAllLocations().where((l) =>
      l.category == LocationCategory.canteen ||
      l.category == LocationCategory.atm ||
      l.category == LocationCategory.worship ||
      l.category == LocationCategory.parking ||
      l.category == LocationCategory.health
    ).toList();
  }
}
