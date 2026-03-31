import 'package:flutter/foundation.dart';

class SessionController extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _email;
  String? _displayName;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String get email => _email ?? '';
  String get displayName => _displayName ?? 'Guest';

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (_isLoading) {
      return;
    }

    _isLoading = true;
    notifyListeners();

    await Future<void>.delayed(const Duration(milliseconds: 650));

    _email = email.trim();
    _displayName = _deriveDisplayName(_email!);
    _isAuthenticated = true;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> signInWithProvider(String provider) async {
    if (_isLoading) {
      return;
    }

    final providerEmail = switch (provider) {
      'Google' => 'aarav@caterflow.com',
      'Apple' => 'events@icloud.com',
      _ => 'planner@caterflow.com',
    };

    await signInWithEmail(email: providerEmail, password: provider);
  }

  void signOut() {
    _isAuthenticated = false;
    _isLoading = false;
    _email = null;
    _displayName = null;
    notifyListeners();
  }

  String _deriveDisplayName(String email) {
    final localPart = email.split('@').first.trim();
    if (localPart.isEmpty) {
      return 'CaterFlow Client';
    }

    return localPart
        .split(RegExp(r'[._-]+'))
        .where((part) => part.isNotEmpty)
        .map(
          (part) =>
              '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
        )
        .join(' ');
  }
}
