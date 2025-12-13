class UserProfile {
  final String? username;
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? role;
  final String? fullName;
  final String? mobileNumber;
  final String? dateOfBirth;
  final String? profileImagePath;

  UserProfile({
    this.username,
    this.email,
    this.password,
    this.confirmPassword,
    this.role,
    this.fullName,
    this.mobileNumber,
    this.dateOfBirth,
    this.profileImagePath,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'role': role,
      'fullName': fullName,
      'mobileNumber': mobileNumber,
      'dateOfBirth': dateOfBirth,
      'profileImagePath': profileImagePath,
    };
  }

  // Create from JSON
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      username: json['username'],
      email: json['email'],
      password: json['password'],
      confirmPassword: json['confirmPassword'],
      role: json['role'],
      fullName: json['fullName'],
      mobileNumber: json['mobileNumber'],
      dateOfBirth: json['dateOfBirth'],
      profileImagePath: json['profileImagePath'],
    );
  }

  // Copy with method for updates
  UserProfile copyWith({
    String? username,
    String? email,
    String? password,
    String? confirmPassword,
    String? role,
    String? fullName,
    String? mobileNumber,
    String? dateOfBirth,
    String? profileImagePath,
  }) {
    return UserProfile(
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      role: role ?? this.role,
      fullName: fullName ?? this.fullName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }
}
