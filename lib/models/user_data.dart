class UserData {
  final String name;
  final String email;
  final String? phone;

  const UserData({
    required this.name,
    required this.email,
    this.phone,
  });


  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
    };
  }

  factory UserData.fromMap(Map<String, dynamic> map) {
    return UserData(
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String?,
    );
  }

}