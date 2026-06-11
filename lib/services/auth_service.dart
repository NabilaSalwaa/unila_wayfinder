import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;
  String? get errorMessage => _errorMessage;

  AuthService() {
    _firebaseAuth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  Future<bool> login(String npm, String password) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final userQuery = await _firestore
          .collection('users')
          .where('npm', isEqualTo: npm)
          .limit(1)
          .get();

      if (userQuery.docs.isEmpty) {
        throw Exception('NPM tidak ditemukan');
      }

      final email = userQuery.docs.first.get('email') as String;

      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e.toString());
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String npm, String name, String email, String password) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final existingUser = await _firestore
          .collection('users')
          .where('npm', isEqualTo: npm)
          .limit(1)
          .get();

      if (existingUser.docs.isNotEmpty) {
        throw Exception('NPM sudah terdaftar');
      }

      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'npm': npm,
        'name': name,
        'email': email,
        'created_at': DateTime.now(),
        'favorites': [],
        'profile_photo_url': null,
      });

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e.toString());
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error logging out: $e');
      }
    }
  }

  String _getErrorMessage(String error) {
    if (error.contains('user-not-found')) {
      return 'User tidak ditemukan';
    } else if (error.contains('wrong-password')) {
      return 'Password salah';
    } else if (error.contains('weak-password')) {
      return 'Password terlalu lemah';
    } else if (error.contains('email-already-in-use')) {
      return 'Email sudah terdaftar';
    }
    return 'Terjadi kesalahan. Silakan coba lagi.';
  }
}
