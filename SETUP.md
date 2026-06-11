# 🚀 Panduan Setup UNILA WayFinder

Dokumen ini berisi panduan lengkap untuk setup dan menjalankan aplikasi UNILA WayFinder di environment lokal Anda.

---

## 📋 Prasyarat

Pastikan Anda sudah menginstall:

1. **Flutter SDK** (v3.0.0 atau lebih tinggi)
   - Download dari: https://flutter.dev/docs/get-started/install
   - Verifikasi: `flutter --version`

2. **Dart SDK** (v3.0.0 atau lebih tinggi)
   - Biasanya sudah termasuk dalam Flutter SDK
   - Verifikasi: `dart --version`

3. **Android Studio** (untuk development Android)
   - Download dari: https://developer.android.com/studio

4. **Git** (untuk version control)
   - Download dari: https://git-scm.com/

---

## 🔐 Setup Firebase

### 1. Buat Firebase Project

1. Buka https://console.firebase.google.com
2. Klik "Create Project"
3. Isi nama project: `unila-wayfinder`
4. Pilih lokasi: Indonesia
5. Klik "Create Project"

### 2. Setup Firebase untuk Android

1. Di Firebase Console, klik "Add App" → Android
2. Package Name: `com.example.unila_wayfinder`
3. Isi nickname dan SHA-1 (optional untuk dev)
4. Download `google-services.json`
5. Letakkan di folder `android/app/`

### 3. Enable Firebase Services

Di Firebase Console → Build:

- ✅ **Authentication**
  - Enable Email/Password authentication
  
- ✅ **Firestore Database**
  - Create Database
  - Start in Test Mode (untuk development)
  
- ✅ **Cloud Storage**
  - Create Bucket
  - Default location: asia-southeast1 (Jakarta)

---

## 🗺️ Setup Google Maps API

### 1. Aktifkan Google Maps API

1. Buka https://console.cloud.google.com
2. Pilih project yang sama dengan Firebase
3. Cari "Maps SDK for Android"
4. Klik "Enable"

### 2. Dapatkan API Key

1. Di Cloud Console → Credentials
2. Klik "Create Credentials" → API Key
3. Copy API Key

### 3. Setup di Aplikasi

Edit `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest ...>
    <application ...>
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_API_KEY_HERE"/>
    </application>
</manifest>
```

Ganti `YOUR_API_KEY_HERE` dengan API Key yang sudah Anda copy.

---

## 🛠️ Setup Project Lokal

### 1. Clone Repository

```bash
git clone https://github.com/yourusername/unila_wayfinder.git
cd unila_wayfinder
```

### 2. Install Dependencies

```bash
# Install Flutter dependencies
flutter pub get

# Upgrade dependencies (optional)
flutter pub upgrade
```

### 3. Update Firebase Options

Edit `lib/firebase_options.dart` dengan konfigurasi Firebase Anda:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_ANDROID_API_KEY',
  appId: 'YOUR_ANDROID_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  databaseURL: 'https://YOUR_PROJECT_ID.firebaseio.com',
);
```

Dapatkan nilai-nilai ini dari Firebase Console → Project Settings → Your apps.

### 4. Setup Data Kampus di Firebase

1. Buka Firebase Console → Firestore
2. Create Collection: `locations`
3. Add Documents dengan struktur:

```json
{
  "id_lokasi": "1",
  "nama_lokasi": "Fakultas Teknik",
  "latitude": -4.351,
  "longitude": 105.267,
  "kategori": "Fakultas",
  "foto": "https://...",
  "deskripsi": "Gedung Fakultas Teknik UNILA",
  "jam_operasional": "08:00 - 17:00",
  "fasilitas": ["Laboratorium", "Ruang Kelas", "Kafeteria"]
}
```

---

## ▶️ Menjalankan Aplikasi

### Untuk Android

```bash
# Pastikan Android emulator sudah running atau device terhubung
flutter run -v

# Atau untuk specific device
flutter devices  # List semua device
flutter run -d <device_id>
```

### Untuk iOS

```bash
cd ios
pod install
cd ..
flutter run
```

---

## 🔍 Troubleshooting

### Error: "Could not find google-services.json"

**Solusi:**
- Pastikan `android/app/google-services.json` sudah ada
- Jalankan `flutter clean` kemudian `flutter pub get`

### Error: "No internet permission"

**Solusi:**
- Pastikan permissions di `AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### Error: "Firebase initialization failed"

**Solusi:**
- Update `google-services.json` dari Firebase Console
- Pastikan project ID di `firebase_options.dart` sesuai
- Jalankan `flutter clean && flutter pub get`

### GPS tidak bekerja di Emulator

**Solusi:**
- Di Android Emulator, buka Settings → Location
- Enable Location Services
- Atau gunakan physical device untuk testing GPS

### Maps tidak tampil

**Solusi:**
- Pastikan Google Maps API sudah enabled
- API Key sudah benar di `AndroidManifest.xml`
- Restart emulator atau device

---

## 📝 Database Setup Sample Data

### Create Collection: locations

```sql
-- Contoh data untuk database seeding
{
  "locations": [
    {
      "id_lokasi": "1",
      "nama_lokasi": "Fakultas Teknik",
      "latitude": -4.351,
      "longitude": 105.267,
      "kategori": "Fakultas",
      "foto": "URL_FOTO",
      "deskripsi": "Gedung Fakultas Teknik"
    },
    {
      "id_lokasi": "2",
      "nama_lokasi": "Perpustakaan",
      "latitude": -4.352,
      "longitude": 105.268,
      "kategori": "Fasilitas",
      "foto": "URL_FOTO",
      "deskripsi": "Perpustakaan Pusat UNILA"
    },
    // ... lebih banyak lokasi
  ]
}
```

---

## 🚀 Build Production

### Build APK Android

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-app.apk
```

### Build iOS

```bash
flutter build ios --release
# Output: build/ios/ipa/
```

---

## 📞 Support

Jika mengalami masalah:

1. Cek documentation di: https://flutter.dev
2. Cek Firebase docs: https://firebase.google.com/docs
3. Buat issue di repository ini

---

**Happy Coding! 🎉**
