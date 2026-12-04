import 'package:hollylist_app/data/services/auth/auth_manager.dart';

/// A session without any server: logged in from the start, or not.
class FakeAuthManager extends AuthManager {
  FakeAuthManager(this.initialStatus);

  final AuthStatus initialStatus;
  bool _hasJustLoggedIn = false;

  @override
  AuthStatus build() => initialStatus;

  @override
  bool get hasJustLoggedIn => _hasJustLoggedIn;

  @override
  Future<void> login(String jwt) async {
    _hasJustLoggedIn = true;
    state = AuthStatus.authenticated;
  }

  @override
  Future<void> logout() async {
    _hasJustLoggedIn = false;
    state = AuthStatus.unauthenticated;
  }
}
