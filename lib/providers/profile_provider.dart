import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class ProfileProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  UserProfile? _profile;
  bool _isLoading = false;
  String? _statusMessage;

  UserProfile? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get statusMessage => _statusMessage;

  void loadProfile() {
    final user = _authService.currentUser;
    _profile = user == null
        ? UserProfile(
            uid: '',
            name: 'Agri User',
            email: '',
            farmName: 'Smart Farm',
            phone: '',
          )
        : UserProfile(
            uid: user.uid,
            name: user.displayName ?? 'Agri User',
            email: user.email ?? '',
            farmName: 'Smart Farm',
            phone: user.phoneNumber ?? '',
          );
    notifyListeners();
  }

  Future<void> saveProfile(UserProfile profile) async {
    _setLoading(true);
    await _firestoreService.saveProfile(profile);
    await _authService.updateDisplayName(profile.name);
    _profile = profile;
    _statusMessage = 'Profile updated successfully';
    _setLoading(false);
  }

  Future<void> changePassword(String password) async {
    _setLoading(true);
    await _authService.changePassword(password);
    _statusMessage = 'Password updated successfully';
    _setLoading(false);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
