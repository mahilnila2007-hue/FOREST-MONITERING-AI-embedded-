class Validators {
  static String? requiredField(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? email(String? value) {
    final result = requiredField(value, 'Email');
    if (result != null) return result;
    final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!pattern.hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? password(String? value) {
    final result = requiredField(value, 'Password');
    if (result != null) return result;
    if (value!.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? ipAddress(String? value) {
    final result = requiredField(value, 'IP address');
    if (result != null) return result;
    final pattern = RegExp(
      r'^((25[0-5]|2[0-4]\d|[01]?\d\d?)\.){3}(25[0-5]|2[0-4]\d|[01]?\d\d?)$',
    );
    if (!pattern.hasMatch(value!.trim())) {
      return 'Enter a valid IPv4 address';
    }
    return null;
  }
}
