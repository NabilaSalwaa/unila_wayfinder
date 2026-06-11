import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1F77D2);
  static const Color primaryDark = Color(0xFF156AB8);
  static const Color secondary = Color(0xFF00BCD4);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppRadius {
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
  static const double xxl = 20.0;
  static const double full = 1000.0;
}

class AppFontSize {
  static const double xs = 12.0;
  static const double sm = 14.0;
  static double md = 16.0;
  static const double lg = 18.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double h1 = 32.0;
  static const double h2 = 28.0;
  static const double h3 = 24.0;
}

class AppDuration {
  static const Duration veryFast = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 1000);
}

class AppStrings {
  // App
  static const String appName = 'UNILA WayFinder';
  static const String appVersion = '1.0.0';
  
  // Auth
  static const String loginTitle = 'Masuk ke Akun';
  static const String loginNPM = 'NPM';
  static const String loginPassword = 'Password';
  static const String loginButton = 'Masuk';
  
  // Navigation
  static const String mapTitle = 'Peta Kampus';
  static const String searchTitle = 'Cari Lokasi';
  static const String navigationTitle = 'Navigasi';
  static const String compassTitle = 'Kompas';
  static const String favoriteTitle = 'Lokasi Favorit';
  static const String nearbyTitle = 'Fasilitas Terdekat';
  
  // Messages
  static const String loading = 'Memuat...';
  static const String error = 'Terjadi kesalahan';
  static const String success = 'Berhasil';
  static const String noData = 'Data tidak ditemukan';
}

class AppAssets {
  // Images
  static const String logo = 'assets/images/logo.png';
  static const String splash = 'assets/images/splash.png';
  
  // Icons
  static const String mapIcon = 'assets/icons/map.svg';
  static const String compassIcon = 'assets/icons/compass.svg';
}

// Default coordinates untuk UNILA
class UNILACoordinates {
  static const double latitude = -4.351;
  static const double longitude = 105.267;
  static const String address = 'Universitas Lampung, Bandar Lampung';
}

// Kategori Lokasi
class LocationCategories {
  static const String faculty = 'Fakultas';
  static const String facility = 'Fasilitas';
  static const String library = 'Perpustakaan';
  static const String laboratory = 'Laboratorium';
  static const String parking = 'Parkir';
  static const String mosque = 'Masjid';
  static const String canteen = 'Kantin';
}
