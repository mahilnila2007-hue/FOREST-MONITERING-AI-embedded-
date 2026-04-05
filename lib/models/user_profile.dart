class UserProfile {
  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    required this.farmName,
    required this.phone,
  });

  final String uid;
  final String name;
  final String email;
  final String farmName;
  final String phone;

  Map<String, dynamic> toMap() => {
    'uid': uid,
    'name': name,
    'email': email,
    'farmName': farmName,
    'phone': phone,
  };

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid']?.toString() ?? '',
      name: map['name']?.toString() ?? 'Agri User',
      email: map['email']?.toString() ?? '',
      farmName: map['farmName']?.toString() ?? 'Smart Farm',
      phone: map['phone']?.toString() ?? '',
    );
  }
}
