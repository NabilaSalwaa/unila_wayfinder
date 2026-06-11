# UNILA WayFinder
## Smart Campus Navigation and Direction System

Aplikasi mobile Android modern untuk membantu mahasiswa Universitas Lampung menemukan lokasi gedung, ruang kelas, laboratorium, perpustakaan, dan fasilitas kampus lainnya menggunakan integrasi sensor GPS dan Compass Sensor secara real-time.

---

## 📋 Fitur Utama

### 1. **Dashboard**
- Menampilkan nama pengguna
- Lokasi saat ini dengan alamat
- Cuaca sederhana berdasarkan GPS
- Shortcut lokasi favorit

### 2. **Peta Kampus Interaktif**
- Integrasi Google Maps dengan marker lengkap
- Posisi pengguna real-time
- Menampilkan seluruh gedung kampus:
  - Fakultas Teknik, Pertanian, Kedokteran
  - Perpustakaan
  - Gedung Serbaguna
  - Laboratorium Komputer
  - Area Parkir
  - Masjid Kampus

### 3. **Pencarian Lokasi Cerdas**
- Search lokasi kampus
- Menampilkan:
  - Nama lokasi
  - Foto lokasi
  - Jarak dari pengguna
  - Tombol navigasi langsung

### 4. **Mode Navigasi Real-Time**
- Rute tercepat dengan algoritma routing
- Jarak tempuh akurat
- Estimasi waktu tiba (ETA)
- Arah panah real-time berbasis kompas
- Instruksi navigasi: "Belok kanan dalam 20 meter"

### 5. **Kompas Digital**
- Animasi kompas real-time
- Derajat arah (0°–360°)
- Arah mata angin lengkap
- Penunjuk arah tujuan yang otomatis mengikuti orientasi pengguna

### 6. **Fasilitas Terdekat**
- Pencarian otomatis fasilitas terdekat:
  - Kantin
  - Toilet
  - Mushola
  - ATM
  - Area Parkir
- Urut berdasarkan jarak terdekat

### 7. **Lokasi Favorit**
- Simpan lokasi favorit pengguna
- Akses cepat ke lokasi yang sering dikunjungi

### 8. **Navigasi Darurat**
- Tombol "Find My Nearest Building"
- Otomatis mencari gedung terdekat
- Navigasi langsung ke gedung tersebut

---

## 🛠️ Teknologi

### Frontend
- **Framework**: Flutter 3.x
- **Design**: Material Design 3
- **State Management**: Provider

### Backend & Database
- **Authentication**: Firebase Authentication
- **Database**: Firebase Firestore
- **Storage**: Firebase Cloud Storage

### Sensor & Maps
- **Location**: GPS Sensor (Geolocator)
- **Direction**: Compass Sensor (Magnetometer)
- **Maps**: Google Maps API v2

### Dependencies Utama
```yaml
- google_maps_flutter: Maps integration
- geolocator: GPS & location services
- flutter_compass: Compass sensor
- firebase_core: Firebase initialization
- firebase_auth: User authentication
- cloud_firestore: Real-time database
- provider: State management
- location: Advanced location services
```

---

## 📱 Halaman Aplikasi

1. **Splash Screen** - Logo dan animasi loading
2. **Login Screen** - NPM dan Password
3. **Home Screen** - Dashboard utama dengan shortcut fitur
4. **Campus Map Screen** - Peta interaktif kampus
5. **Search Results Screen** - Hasil pencarian lokasi
6. **Navigation Screen** - Navigasi real-time
7. **Compass Screen** - Tampilan kompas full-screen
8. **Location Detail Screen** - Detail lokasi dengan foto dan deskripsi

---

## 🗄️ Struktur Database

### Collection: `locations`
```
{
  id_lokasi: string
  nama_lokasi: string
  latitude: double
  longitude: double
  kategori: string
  foto: string (URL)
  deskripsi: text
  jam_operasional: string (optional)
  fasilitas: array
}
```

### Collection: `users`
```
{
  npm: string
  name: string
  email: string
  created_at: timestamp
  favorites: array (location IDs)
  profile_photo_url: string
}
```

---

## 🚀 Setup & Instalasi

### Prerequisites
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android SDK (untuk build Android)
- Firebase Project

### Langkah-langkah Instalasi

1. **Clone Repository**
   ```bash
   git clone https://github.com/yourusername/unila_wayfinder.git
   cd unila_wayfinder
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Firebase**
   - Buat project di [Firebase Console](https://console.firebase.google.com)
   - Download `google-services.json` untuk Android
   - Letakkan di `android/app/`
   - Update `lib/firebase_options.dart` dengan konfigurasi Firebase Anda

4. **Setup Google Maps API**
   - Aktifkan Google Maps API di Firebase Console
   - Dapatkan API Key
   - Tambahkan ke `android/app/src/main/AndroidManifest.xml`:
     ```xml
     <meta-data
         android:name="com.google.android.geo.API_KEY"
         android:value="YOUR_API_KEY"/>
     ```

5. **Run Aplikasi**
   ```bash
   flutter run
   ```

---

## 📋 Permissions yang Diperlukan

### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Aplikasi membutuhkan akses lokasi untuk navigasi kampus</string>
<key>NSMotionUsageDescription</key>
<string>Aplikasi membutuhkan akses sensor kompas untuk arah navigasi</string>
```

---

## 💡 Nilai Inovasi Mobile Computing

1. ✅ Integrasi GPS real-time
2. ✅ Integrasi Compass Sensor real-time  
3. ✅ Navigasi berbasis arah pengguna
4. ✅ Pencarian lokasi kampus pintar
5. ✅ Monitoring posisi pengguna secara live
6. ✅ Visualisasi rute interaktif
7. ✅ Pemanfaatan sensor sesuai konsep Mobile Computing

---

## 📊 Hasil yang Diharapkan

Aplikasi mampu:
- ✅ Mengetahui posisi mahasiswa secara real-time menggunakan GPS
- ✅ Menentukan arah hadap pengguna menggunakan Compass Sensor
- ✅ Menampilkan rute menuju gedung tujuan
- ✅ Mengarahkan pengguna dengan panah navigasi yang mengikuti kompas
- ✅ Membantu menemukan lokasi kampus dengan antarmuka profesional setara aplikasi navigasi modern

---

## 📞 Tim Pengembang

- **Mata Kuliah**: Mobile Computing
- **Universitas**: Universitas Lampung
- **Aplikasi**: UNILA WayFinder v1.0.0

---

## 📄 Lisensi

Project ini menggunakan lisensi MIT. Silakan lihat file LICENSE untuk detail lebih lanjut.

---

## 🤝 Kontribusi

Kontribusi sangat diterima! Silakan buat pull request dengan perubahan yang Anda inginkan.

---

## 📧 Hubungi Kami

Untuk pertanyaan atau saran, silakan hubungi tim pengembang melalui email atau buat issue di repository ini.
