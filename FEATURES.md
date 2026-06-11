# 🎯 Fitur UNILA WayFinder

Dokumentasi lengkap tentang semua fitur yang tersedia di aplikasi UNILA WayFinder.

---

## 1. 📊 Dashboard

### Deskripsi
Halaman utama yang menampilkan informasi singkat tentang pengguna dan lokasi saat ini.

### Komponen
- **User Greeting** - Ucapan "Selamat datang" dengan nama pengguna
- **Current Location** - Lokasi saat ini dengan alamat lengkap
- **Weather Widget** - Cuaca singkat berdasarkan GPS
- **Quick Shortcuts** - Akses cepat ke lokasi favorit

### Teknologi
- GPS untuk mendapatkan lokasi real-time
- Geocoding untuk konversi koordinat ke alamat

---

## 2. 🗺️ Peta Kampus

### Deskripsi
Tampilan peta interaktif yang menampilkan seluruh lokasi-lokasi penting di kampus UNILA.

### Fitur
- Zoom & pan peta
- Posisi pengguna ditampilkan dengan marker khusus
- Marker untuk setiap lokasi kampus
- Info window untuk setiap marker
- Polyline untuk rute navigasi

### Lokasi yang Ditampilkan
- ✅ Fakultas (Teknik, Pertanian, Kedokteran, dll)
- ✅ Perpustakaan Pusat
- ✅ Gedung Rektorat
- ✅ Gedung Serbaguna
- ✅ Laboratorium (Komputer, Teknik, dll)
- ✅ Area Parkir
- ✅ Masjid Kampus
- ✅ Kantin
- ✅ Toilet & Mushola
- ✅ ATM

### Teknologi
- Google Maps Flutter SDK
- Custom markers untuk setiap kategori
- Clustering untuk markers yang banyak

---

## 3. 🔍 Pencarian Lokasi Cerdas

### Deskripsi
Fitur pencarian untuk menemukan lokasi kampus dengan cepat dan akurat.

### Cara Kerja
1. User memasukkan nama lokasi atau kategori
2. App mencari di database Firestore
3. Menampilkan hasil pencarian dengan foto dan info
4. User bisa tap untuk detail atau langsung navigasi

### Hasil Pencarian Menampilkan
- Nama lokasi
- Foto lokasi
- Jarak dari pengguna saat ini
- Kategori lokasi
- Rating (future)
- Tombol "Navigasi" & "Detail"

### Teknologi
- Firestore full-text search
- Real-time filtering
- Image caching

### Contoh Query
```
"Laboratorium PSTI"
"Fakultas Teknik"
"Perpustakaan"
"Area Parkir"
```

---

## 4. 🧭 Mode Navigasi Real-Time

### Deskripsi
Fitur utama yang membantu pengguna menavigasi ke lokasi tujuan dengan panduan real-time.

### Komponen
- **Maps dengan Marker Tujuan**
  - Menampilkan peta jalan di kampus
  - Marker pengguna (biru)
  - Marker tujuan (merah)
  - Polyline rute

- **Distance & ETA**
  - Jarak real-time ke tujuan
  - Estimasi waktu tiba
  - Unit: meter/kilometer

- **Navigation Instructions**
  - Instruksi turn-by-turn
  - Contoh: "Belok kanan dalam 20 meter"
  - Bekerja berbasis kompas sensor

- **Arrow Direction**
  - Panah yang menunjuk ke tujuan
  - Mengikuti kompas sensor
  - Real-time orientation

### Teknologi
- GPS untuk tracking lokasi
- Compass sensor untuk arah
- Bearing calculation untuk instruksi

### Algoritma
```
1. Get current position (lat, lng)
2. Get target position (lat, lng)
3. Calculate distance: Haversine formula
4. Calculate bearing: Atan2 formula
5. Get compass heading
6. Calculate relative bearing
7. Generate instruction based on relative bearing
8. Update real-time setiap GPS update
```

---

## 5. 🧭 Kompas Digital

### Deskripsi
Tampilan kompas full-screen yang menampilkan arah hadap pengguna dan target.

### Fitur
- **Animasi Kompas**
  - Jarum kompas berputar sesuai arah pengguna
  - Smooth animation
  - Real-time update

- **Derajat Arah**
  - 0° = Utara
  - 90° = Timur
  - 180° = Selatan
  - 270° = Barat

- **Cardinal Direction**
  - Arah mata angin: U, TL, T, TG, S, BD, B, BL
  - Tampilkan arah dalam bahasa Indonesia
  - Update real-time

- **Target Direction**
  - Panah yang menunjuk ke tujuan
  - Warna berbeda dari arah hadap
  - Label arah target

### Teknologi
- Flutter Compass untuk sensor
- Custom canvas untuk animasi
- Transform untuk rotasi smooth

---

## 6. 📍 Fasilitas Terdekat

### Deskripsi
Fitur otomatis yang menampilkan fasilitas terdekat dari posisi pengguna saat ini.

### Jenis Fasilitas
- ☕ Kantin
- 🚽 Toilet
- 🕌 Mushola
- 🏧 ATM
- 🅿️ Area Parkir
- 📚 Perpustakaan (jika dekat)

### Cara Kerja
1. Dapatkan lokasi pengguna (GPS)
2. Query database untuk semua lokasi
3. Hitung jarak ke masing-masing lokasi
4. Sort berdasarkan jarak terdekat
5. Tampilkan top 5 fasilitas terdekat

### Informasi yang Ditampilkan
- Nama fasilitas
- Jarak (meter/kilometer)
- Kategori
- Tombol navigasi

### Teknologi
- Haversine formula untuk distance calculation
- Firestore distance query
- Real-time update saat GPS bergerak

---

## 7. ⭐ Lokasi Favorit

### Deskripsi
Fitur yang memungkinkan pengguna menyimpan lokasi favorit untuk akses cepat.

### Fungsi
- Simpan lokasi ke favorit dengan satu tap
- Akses cepat dari home screen
- Hapus dari favorit
- Organisasi dengan kategori

### Lokasi yang Bisa Disimpan
- Ruang kelas favorit
- Laboratorium favorit
- Fakultas favorit
- Kantin favorit
- Lokasi meeting favorit
- Atau lokasi apapun

### Data Penyimpanan
- Disimpan di Firestore
- User-specific data
- Sync across devices

### Teknologi
- Firestore user subcollection
- Real-time sync
- Offline persistence (future)

---

## 8. 🆘 Navigasi Darurat

### Deskripsi
Fitur khusus untuk membantu user yang tersesat menemukan gedung terdekat.

### Cara Kerja
1. User klik tombol "Find My Nearest Building"
2. App mendapatkan lokasi saat ini
3. Query database untuk semua gedung
4. Cari gedung terdekat
5. Otomatis mulai navigasi ke gedung tersebut

### Definisi "Building"
- Semua kategori Fakultas
- Gedung Serbaguna
- Gedung Rektorat
- Perpustakaan
- Laboratorium besar

### Benefit
- Quick rescue saat tersesat
- Emergency access ke landmark terdekat
- Confidence booster untuk mahasiswa baru

---

## 9. 👤 Profil Pengguna

### Deskripsi
Halaman profil yang menampilkan informasi pengguna dan preferensi.

### Informasi Ditampilkan
- NPM
- Nama lengkap
- Email
- Program studi
- Foto profil
- Angkatan

### Fitur
- Edit profil
- Ubah password
- Hapus akun
- About aplikasi
- Logout

---

## 10. 🔐 Autentikasi

### Deskripsi
Sistem login dan registrasi untuk keamanan data pengguna.

### Metode
- Login dengan NPM + Password
- Firebase Authentication
- Email verification (future)

### Proses Login
1. User masukkan NPM & Password
2. Validasi input
3. Query database untuk user dengan NPM
4. Sign in dengan email + password
5. Redirect ke home screen

---

## 11. ⚙️ Pengaturan

### Deskripsi
Halaman pengaturan untuk customisasi preferensi aplikasi.

### Opsi Pengaturan
- Notifikasi
  - [ ] Enable notifications
  - [ ] Campus announcements
  - [ ] Nearby facilities alerts

- Lokasi
  - [ ] Share location
  - [ ] GPS accuracy
  - [ ] Location history

- Tampilan
  - [ ] Dark mode
  - [ ] Theme color
  - [ ] Map style

- Privasi
  - [ ] Data tracking
  - [ ] Analytics

---

## 12. 📢 Notifikasi (Future)

### Deskripsi
Sistem notifikasi untuk event dan update penting.

### Jenis Notifikasi
- Campus announcements
- Fasilitas terdekat tersedia
- Reminder perjalanan
- Event kampus

### Teknologi
- Firebase Cloud Messaging
- Local notifications

---

## 13. 🌙 Dark Mode (Future)

### Deskripsi
Mode gelap untuk kenyamanan mata di malam hari.

### Implementasi
- System dark mode detection
- Manual toggle
- Theme persistence

---

## 14. 📱 Responsive Design

### Deskripsi
Aplikasi dapat digunakan di berbagai ukuran device.

### Support
- Phone (4.5" - 7")
- Tablet (7" - 10"+)
- Portrait & Landscape

---

## 15. 🌐 Offline Support (Future)

### Deskripsi
Aplikasi masih berfungsi meski tidak ada internet.

### Fitur Offline
- View cached maps
- View favorite locations
- View search history
- Compass tetap bekerja

### Sync saat Online
- Update lokasi di Firestore
- Sync favorites
- Update profile

---

## Fitur Teknologi Mobile Computing

| Fitur | Sensor | Teknologi |
|-------|--------|-----------|
| Navigation | GPS | Geolocator |
| Direction | Compass | Flutter Compass |
| Maps | Location | Google Maps |
| Distance | GPS | Haversine Formula |
| ETA | GPS | Speed Calculation |
| Tracking | GPS | Stream Position |
| Bearing | Compass | Bearing Calculation |

---

## 📊 Maturity Level

| Fitur | Status | Progress |
|-------|--------|----------|
| Dashboard | ✅ Ready | 100% |
| Peta Kampus | 🔧 In Progress | 60% |
| Search | ✅ Ready | 100% |
| Navigation | 🔧 In Progress | 70% |
| Kompas | ✅ Ready | 100% |
| Nearby | 🔧 In Progress | 50% |
| Favorites | 📝 Planned | 20% |
| Emergency | 📝 Planned | 10% |
| Profile | 📝 Planned | 0% |
| Settings | 📝 Planned | 0% |

---

**Last Updated**: January 2024
**Version**: 1.0.0
