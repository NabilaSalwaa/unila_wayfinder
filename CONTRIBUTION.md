# 🤝 Panduan Kontribusi

Terima kasih telah tertarik berkontribusi pada UNILA WayFinder! Dokumen ini menjelaskan cara berkontribusi dengan baik.

---

## Code of Conduct

- Bersikap baik dan menghormati anggota tim
- Memberikan feedback yang konstruktif
- Fokus pada improvement kode, bukan personal attack
- Dalam bahasa Indonesia atau English dengan jelas

---

## Cara Berkontribusi

### 1. Fork Repository

```bash
git clone https://github.com/yourusername/unila_wayfinder.git
cd unila_wayfinder
```

### 2. Buat Branch Baru

```bash
# Branch naming convention
git checkout -b feature/description-of-feature
# atau
git checkout -b fix/description-of-bug
```

### 3. Commit dengan Pesan Jelas

```bash
# Good
git commit -m "feat: Add GPS tracking feature"
git commit -m "fix: Resolve compass calibration issue"
git commit -m "docs: Update API documentation"

# Bad
git commit -m "update"
git commit -m "fix stuff"
```

### 4. Push dan Create Pull Request

```bash
git push origin feature/description-of-feature
```

Buat Pull Request di GitHub dengan:
- Judul yang deskriptif
- Penjelasan detail tentang perubahan
- Screenshot jika ada UI changes
- Link ke issue yang relevan

---

## Commit Message Format

Gunakan conventional commits:

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Type
- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation
- `style` - Code style (formatting, etc)
- `refactor` - Refactoring code
- `test` - Adding or updating tests
- `chore` - Maintenance tasks

### Scope
- `auth` - Authentication
- `location` - Location/GPS
- `compass` - Compass sensor
- `map` - Maps feature
- `ui` - User interface
- `db` - Database

### Example
```
feat(location): Add real-time location tracking

- Implement location stream with 10m filter
- Add location permission handling
- Update UI with current position

Closes #123
```

---

## Code Style

### Dart Naming Convention

```dart
// Classes: PascalCase
class UserProfile {}

// Variables: camelCase
var userName = 'John';
String? userEmail;

// Constants: camelCase atau CONSTANT_CASE
const double defaultTimeout = 30.0;
const String API_KEY = 'your-key';

// Private: underscore prefix
var _internalValue = 0;
void _privateMethod() {}

// Methods: camelCase
void getUserData() {}
Future<bool> validateEmail(String email) {}
```

### Code Organization

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/user.dart';
import 'services/auth_service.dart';
import 'utils/helpers.dart';

part 'user_provider.dart';

class MyWidget extends StatefulWidget {
  // Constructor
  const MyWidget({Key? key}) : super(key: key);

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  // Variables
  late String _variable;

  // Lifecycle methods
  @override
  void initState() {
    super.initState();
    // Initialize
  }

  @override
  void dispose() {
    // Cleanup
    super.dispose();
  }

  // Methods
  void _privateMethod() {}
  
  // Build method (last)
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### Comments

```dart
// Use comments untuk explain "why", bukan "what"

// Good
// Delay execution untuk allow UI to update
Future.delayed(Duration(milliseconds: 100)).then((_) {
  _fetchData();
});

// Bad
// Get the data from the server
Future<List<Data>> getData() async {
  return await http.get('url');
}
```

---

## File Structure

Ikuti struktur folder yang sudah ada:

```
lib/
├── models/          # Data models only
├── screens/         # UI Screens
├── services/        # Business logic
├── widgets/         # Reusable widgets
└── utils/           # Helpers & constants
```

### Jangan
- ❌ Buat folder `utilities` (gunakan `utils`)
- ❌ Mix business logic dengan UI
- ❌ Buat huge files (split jika > 500 lines)
- ❌ Import circular dependencies

---

## Testing

### Unit Tests

```dart
void main() {
  group('LocationService', () {
    test('should calculate distance correctly', () {
      final service = LocationService();
      final distance = service.calculateDistance(
        userLat: 0,
        userLng: 0,
        targetLat: 1,
        targetLng: 1,
      );
      expect(distance, greaterThan(0));
    });
  });
}
```

### Widget Tests

```dart
void main() {
  testWidgets('LoginScreen shows error on invalid input', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    await tester.enterText(find.byType(TextField).first, '');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpWidget(const MyApp());
    
    expect(find.text('NPM tidak boleh kosong'), findsOneWidget);
  });
}
```

---

## Documentation

### Comments Format

```dart
/// Calculates distance between two coordinates using Haversine formula.
///
/// [userLat] and [userLng] are the user's current position.
/// [targetLat] and [targetLng] are the destination coordinates.
///
/// Returns distance in kilometers.
double calculateDistance({
  required double userLat,
  required double userLng,
  required double targetLat,
  required double targetLng,
}) {
  // Implementation
}
```

### README Updates

Jika menambah fitur baru, update:
- `README.md` - Add feature description
- `FEATURES.md` - Add detailed feature info
- `ARCHITECTURE.md` - Update if changing structure

---

## Pull Request Checklist

- [ ] Code mengikuti style guide
- [ ] Tidak ada console errors/warnings
- [ ] Tests sudah ditambahkan
- [ ] Documentation sudah updated
- [ ] Commit messages jelas dan meaningful
- [ ] No breaking changes (atau dengan alasan jelas)

---

## Review Process

1. Automated checks akan jalan (linting, tests)
2. Code review oleh team members
3. Feedback atau approval
4. Merge ke main branch
5. Deploy ke production

---

## Reporting Issues

### Bug Report

```markdown
**Deskripsi Bug**
Jelaskan bug dengan jelas

**Steps to Reproduce**
1. Langkah 1
2. Langkah 2
3. Langkah 3

**Expected Behavior**
Apa yang seharusnya terjadi

**Actual Behavior**
Apa yang benar-benar terjadi

**Environment**
- Device: Pixel 5
- Android Version: 11
- Flutter Version: 3.0.0
- App Version: 1.0.0

**Screenshots**
Attach screenshot jika helpful
```

### Feature Request

```markdown
**Deskripsi Fitur**
Jelaskan fitur yang diinginkan

**Use Case**
Kapan fitur ini akan digunakan

**Alternatif**
Cara lain untuk solve problem ini

**Additional Context**
Info tambahan
```

---

## Development Workflow

### Setup Local Environment

```bash
# Clone repository
git clone https://github.com/yourusername/unila_wayfinder.git
cd unila_wayfinder

# Install dependencies
flutter pub get

# Create new branch
git checkout -b feature/your-feature

# Start development
flutter run
```

### Before Submitting PR

```bash
# Format code
dart format lib/

# Run linter
flutter analyze

# Run tests
flutter test

# Build
flutter build apk --debug
```

---

## Questions?

- Buka issue untuk pertanyaan
- Discussion di GitHub Discussions
- Email ke team@unila.ac.id

---

**Happy Contributing! 🎉**
