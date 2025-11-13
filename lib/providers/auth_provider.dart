import '../services/firebase_service.dart';
import '../models/user.dart' as app_user;

// Simple auth provider without Riverpod (will upgrade later)
class SimpleAuthProvider {
  final FirebaseService _firebaseService = FirebaseService();
  bool _isAuthenticated = false;
  app_user.User? _user;
  String? _role; // customer, vendor, admin
  String? _error;

  bool get isAuthenticated => _isAuthenticated;
  app_user.User? get user => _user;
  String? get role => _role;
  String? get error => _error;

  Future<void> login(String email, String password) async {
    try {
      final result = await _firebaseService.signInWithEmailAndPassword(
        email,
        password,
      );
      if (result['error'] != null) {
        _isAuthenticated = false;
        _error = result['error'].toString();
      } else {
        // In a real app, you would get the user data from Firebase
        // For now, we'll use mock data
        _isAuthenticated = true;
        _user = null; // Would be the actual user object
        _role = 'customer'; // Would be determined by user data
        _error = null;
      }
    } catch (e) {
      _isAuthenticated = false;
      _error = e.toString();
    }
  }

  Future<void> register(String email, String password) async {
    try {
      final result = await _firebaseService.createUserWithEmailAndPassword(
        email,
        password,
      );
      if (result['error'] != null) {
        _isAuthenticated = false;
        _error = result['error'].toString();
      } else {
        // In a real app, you would get the user data from Firebase
        _isAuthenticated = true;
        _user = null; // Would be the actual user object
        _role = 'customer'; // Would be determined by user data
        _error = null;
      }
    } catch (e) {
      _isAuthenticated = false;
      _error = e.toString();
    }
  }

  Future<void> logout() async {
    await _firebaseService.signOut();
    _isAuthenticated = false;
    _user = null;
    _role = null;
    _error = null;
  }
}
