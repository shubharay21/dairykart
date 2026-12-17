import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/src/state/auth_controller.dart';

void main() {
  group('AuthController', () {
    test('supports demo login, logout, and signUp', () {
      final auth = AuthController();
      expect(auth.isLoggedIn, isFalse);

      auth.loginWithDemo();
      expect(auth.isLoggedIn, isTrue);
      expect(auth.currentUser?.email, 'shubha@dairykart.in');

      auth.logout();
      expect(auth.isLoggedIn, isFalse);

      final err = auth.signUp(
        name: 'Test User',
        email: 'test@example.com',
        phone: '9999999999',
        password: 'pass',
        address: '123 Park St',
        pincode: '700016',
      );
      expect(err, isNull);
      expect(auth.isLoggedIn, isTrue);
      expect(auth.currentUser?.name, 'Test User');
    });
  });
}
