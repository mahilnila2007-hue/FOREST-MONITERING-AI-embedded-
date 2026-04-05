import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../models/user_profile.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  StreamSubscription<User?>? _subscription;

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;
  UserProfile? _profile;

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserProfile? get profile => _profile;

  void initialize() {
    _user = _authService.currentUser;
    _subscription ??= _authService.userChanges.listen((user) async {
      _user = user;
      if (user != null) {
        _profile =
            await _firestoreService.fetchProfile(user.uid) ??
            UserProfile(
              uid: user.uid,
              name: user.displayName ?? 'Agri User',
              email: user.email ?? '',
              farmName: 'Smart Farm',
              phone: '',
            );
      } else {
        _profile = null;
      }
      notifyListeners();
    });
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    _setLoading(true);
    try {
      await _authService.login(email: email, password: password);
      _errorMessage = null;
    } catch (error) {
      _errorMessage = _message(error);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> register(
    String email,
    String password, {
    String name = 'Agri User',
  }) async {
    _setLoading(true);
    try {
      final credential = await _authService.register(
        email: email,
        password: password,
      );
      await credential.user?.updateDisplayName(name);
      await _firestoreService.saveProfile(
        UserProfile(
          uid: credential.user!.uid,
          name: name,
          email: email,
          farmName: 'Smart Farm',
          phone: '',
        ),
      );
      _errorMessage = null;
    } catch (error) {
      _errorMessage = _message(error);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() => _authService.logout();

  Future<void> updateProfile(UserProfile profile) async {
    _setLoading(true);
    try {
      await _firestoreService.saveProfile(profile);
      await _authService.updateDisplayName(profile.name);
      _profile = profile;
      _errorMessage = null;
    } catch (error) {
      _errorMessage = _message(error);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> changePassword(String newPassword) async {
    _setLoading(true);
    try {
      await _authService.changePassword(newPassword);
      _errorMessage = null;
    } catch (error) {
      _errorMessage = _message(error);
    } finally {
      _setLoading(false);
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  String _message(Object error) {
    if (error is FirebaseAuthException) {
      return error.message ?? error.code;
    }
    return error.toString();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
