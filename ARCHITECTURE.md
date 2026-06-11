# 🏗️ Arsitektur UNILA WayFinder

Dokumen ini menjelaskan struktur arsitektur dan desain aplikasi UNILA WayFinder.

---

## 📦 Struktur Folder

```
unila_wayfinder/
├── lib/
│   ├── main.dart                    # Entry point aplikasi
│   ├── firebase_options.dart        # Firebase configuration
│   │
│   ├── models/                      # Data models
│   │   ├── campus_location.dart     # Model lokasi kampus
│   │   └── user_model.dart          # Model pengguna (future)
│   │
│   ├── screens/                     # UI Screens
│   │   ├── splash_screen.dart       # Splash screen
│   │   ├── login_screen.dart        # Login screen
│   │   ├── home_screen.dart         # Home/Dashboard screen
│   │   ├── map_screen.dart          # Maps screen (future)
│   │   ├── navigation_screen.dart   # Navigation screen (future)
│   │   ├── compass_screen.dart      # Compass screen (future)
│   │   └── search_screen.dart       # Search screen (future)
│   │
│   ├── services/                    # Business logic & API calls
│   │   ├── location_service.dart    # GPS location service
│   │   ├── compass_service.dart     # Compass sensor service
│   │   ├── auth_service.dart        # Authentication service
│   │   ├── database_service.dart    # Firebase database operations
│   │   └── notification_service.dart # Push notifications (future)
│   │
│   ├── widgets/                     # Reusable widgets
│   │   ├── custom_button.dart       # Custom button widget
│   │   ├── custom_card.dart         # Custom card widget
│   │   ├── location_card.dart       # Location card widget
│   │   └── compass_widget.dart      # Compass widget
│   │
│   └── utils/                       # Utility functions
│       ├── constants.dart           # App constants
│       ├── validators.dart          # Input validators
│       └── helpers.dart             # Helper functions
│
├── assets/
│   ├── images/                      # Image assets
│   ├── icons/                       # Icon assets
│   └── lottie/                      # Lottie animations
│
├── android/                         # Android native code
│   ├── app/
│   │   ├── google-services.json     # Firebase config
│   │   └── src/main/
│   │       ├── AndroidManifest.xml
│   │       └── res/
│   └── build.gradle
│
├── ios/                             # iOS native code
│   └── Runner/
│       └── Info.plist
│
├── test/                            # Unit & widget tests
│
├── pubspec.yaml                     # Dependencies
├── README.md                        # Project documentation
├── SETUP.md                         # Setup guide
├── ARCHITECTURE.md                  # This file
└── .gitignore                       # Git ignore rules
```

---

## 🏛️ Architectural Pattern

### Clean Architecture + Provider Pattern

```
┌─────────────────────────────────────────┐
│           Presentation Layer             │
│  (Screens, Widgets, UI Components)      │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│       Business Logic Layer               │
│  (Services, Providers, State Management) │
└────────────────┬────────────────────────┘
                 │
                 ▼
┌─────────────────────────────────────────┐
│        Data Layer                       │
│  (Models, Database, Remote API)         │
└─────────────────────────────────────────┘
```

### Data Flow

```
User Interaction (Screen)
    ↓
Event/Action (Gesture, Button)
    ↓
Provider/Service (Business Logic)
    ↓
Database/API Call
    ↓
Model/Entity
    ↓
UI Update (Provider rebuild)
```

---

## 🔄 State Management

### Provider Pattern

Menggunakan **Provider** untuk state management karena:
- ✅ Lightweight dan simple
- ✅ Excellent performance
- ✅ Easy to learn dan understand
- ✅ Good separation of concerns

### Key Providers

```dart
// Authentication
ChangeNotifierProvider(create: (_) => AuthService())

// Location & GPS
ChangeNotifierProvider(create: (_) => LocationService())

// Compass & Direction
ChangeNotifierProvider(create: (_) => CompassService())
```

---

## 🔌 Service Layer

### LocationService
Menangani GPS dan lokasi pengguna:
- Mendapatkan lokasi saat ini
- Tracking lokasi real-time
- Menghitung distance ke tujuan
- Estimasi waktu tiba (ETA)

### CompassService
Menangani sensor kompas:
- Mendapatkan heading pengguna
- Menghitung bearing ke tujuan
- Instruksi navigasi
- Arah mata angin

### AuthService
Menangani autentikasi:
- Login dengan NPM & Password
- Register pengguna baru
- Logout
- Session management

### DatabaseService (Future)
Menangani Firebase Firestore:
- CRUD operations untuk lokasi
- Fetch data kampus
- Favorite locations management
- User profile management

---

## 💾 Database Schema

### Firestore Collections

#### `locations` Collection
```json
{
  "id": "1",
  "id_lokasi": "1",
  "nama_lokasi": "Fakultas Teknik",
  "latitude": -4.351,
  "longitude": 105.267,
  "kategori": "Fakultas",
  "foto": "https://...",
  "deskripsi": "Gedung Fakultas Teknik UNILA",
  "jam_operasional": "08:00 - 17:00",
  "fasilitas": ["Laboratorium", "Ruang Kelas"]
}
```

#### `users` Collection
```json
{
  "uid": "user_id",
  "npm": "1234567890",
  "name": "John Doe",
  "email": "john@example.com",
  "created_at": "2024-01-01T10:00:00Z",
  "favorites": ["1", "2", "3"],
  "profile_photo_url": "https://..."
}
```

---

## 📱 Screen Flow

```
┌─────────────────┐
│ Splash Screen   │
└────────┬────────┘
         │
    Is Logged In?
     /            \
   YES             NO
   /                 \
  ▼                   ▼
┌──────────────┐   ┌─────────────────┐
│ Home Screen  │   │ Login Screen    │
└──────┬───────┘   └────────┬────────┘
       │                    │
       └────────┬───────────┘
                │
    Feature Selection
    │      │      │      │
    ▼      ▼      ▼      ▼
  Maps  Search Navigate Compass
```

---

## 🔄 Navigation

### Route Management
```dart
routes: {
  '/splash': (context) => const SplashScreen(),
  '/login': (context) => const LoginScreen(),
  '/home': (context) => const HomeScreen(),
  '/map': (context) => const MapScreen(),
  '/navigate': (context) => const NavigationScreen(),
  '/compass': (context) => const CompassScreen(),
  '/search': (context) => const SearchScreen(),
}
```

---

## 🎯 Key Design Patterns

### 1. Provider Pattern
Untuk state management dan dependency injection

### 2. Singleton Pattern
Services seperti `LocationService`, `CompassService`

### 3. Model-View Pattern
Screen = View, Service = Business Logic

### 4. Repository Pattern (Future)
Akan digunakan untuk abstraksi data sources

---

## 🔐 Security Considerations

1. **API Keys**
   - Google Maps API Key di AndroidManifest
   - Firebase credentials di firebase_options.dart

2. **Authentication**
   - Firebase Authentication untuk user verification
   - Email & Password authentication

3. **Data Storage**
   - Sensitive data di Firebase (secure by default)
   - SharedPreferences untuk local caching
   - Proper Firebase Security Rules

4. **Permissions**
   - Request GPS permissions saat runtime
   - Compass permissions handled by system

---

## 🚀 Performance Optimization

1. **Location Updates**
   - Batching GPS updates dengan distanceFilter
   - Stop tracking saat screen tidak aktif

2. **Map Rendering**
   - Lazy loading markers
   - Clustering untuk markers yang banyak

3. **Memory Management**
   - Proper disposal of resources
   - Image caching dengan Google Maps

4. **Network**
   - Firestore indexing untuk queries
   - Offline persistence (future)

---

## 📊 Testing Strategy

### Unit Tests
- Service logic testing
- Helper function testing
- Validator testing

### Widget Tests
- Screen rendering
- User interaction
- State management

### Integration Tests
- Full app flow testing
- Firebase integration
- Sensor integration

---

## 📈 Future Enhancements

1. **Offline Mode**
   - Download maps for offline use
   - Cache location data locally

2. **Social Features**
   - Share location dengan teman
   - Review & rating lokasi

3. **Advanced Navigation**
   - AR navigation
   - Voice guidance

4. **Analytics**
   - User behavior tracking
   - Popular routes

5. **Push Notifications**
   - Event notifications
   - Campus announcements

---

## 🤝 Contributing Guidelines

1. Follow folder structure
2. Use Provider for state management
3. Write clean, readable code
4. Add documentation
5. Test your code

---

**Last Updated**: January 2024
**Version**: 1.0.0
