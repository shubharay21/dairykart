import 'package:material_ui/material_ui.dart';

import '../models/user_profile.dart';

/// Demo authentication & user profile controller.
class AuthController extends ChangeNotifier {
  AuthController({bool startLoggedIn = false}) {
    if (startLoggedIn) {
      _currentUser = _demoUser;
    }
  }

  static const UserProfile _demoUser = UserProfile(
    name: 'Shubhadeep Ray',
    email: 'shubha@dairykart.in',
    phone: '+91 98765 43210',
    address: '42 Lake Gardens, Near Milk Booth',
    pincode: '700045',
  );

  final Map<String, String> _credentials = {
    'shubha@dairykart.in': '123456',
  };

  final Map<String, UserProfile> _users = {
    'shubha@dairykart.in': _demoUser,
  };

  UserProfile? _currentUser;

  UserProfile? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  void loginWithDemo() {
    _currentUser = _demoUser;
    notifyListeners();
  }

  /// Returns null on success, or an error message on failure.
  String? login(String email, String password) {
    final normalized = email.trim().toLowerCase();
    if (normalized.isEmpty || password.isEmpty) {
      return 'Please enter email and password';
    }
    final expected = _credentials[normalized];
    if (expected == null || expected != password) {
      return 'Invalid email or password (try Demo Login)';
    }
    _currentUser = _users[normalized];
    notifyListeners();
    return null;
  }

  /// Registers a new demo user and signs them in.
  String? signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String address,
    required String pincode,
  }) {
    final normalized = email.trim().toLowerCase();
    if (name.trim().isEmpty || normalized.isEmpty || password.length < 4) {
      return 'Fill all fields (password min 4 chars)';
    }
    if (_credentials.containsKey(normalized)) {
      return 'Account already exists with this email';
    }

    final profile = UserProfile(
      name: name.trim(),
      email: normalized,
      phone: phone.trim().isEmpty ? '+91 90000 00000' : phone.trim(),
      address: address.trim().isEmpty ? 'Main Street, City' : address.trim(),
      pincode: pincode.trim().isEmpty ? '700001' : pincode.trim(),
    );

    _credentials[normalized] = password;
    _users[normalized] = profile;
    _currentUser = profile;
    notifyListeners();
    return null;
  }

  void updateAddress(String address, String pincode) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      address: address.trim(),
      pincode: pincode.trim(),
    );
    _users[_currentUser!.email] = _currentUser!;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
