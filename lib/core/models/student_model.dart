// class Student {
//   final String id;
//   final String name;
//   final String email;
//   final String phone;
//   final String dateOfBirth;
//   final String address;
//   final String profileImagePath;

//   Student({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.dateOfBirth,
//     required this.address,
//     this.profileImagePath = '',
//   });

//   // Convert to JSON for storage
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'email': email,
//       'phone': phone,
//       'dateOfBirth': dateOfBirth,
//       'address': address,
//       'profileImagePath': profileImagePath,
//     };
//   }

//   // Create from JSON
//   factory Student.fromJson(Map<String, dynamic> json) {
//     return Student(
//       id: json['id'] ?? '',
//       name: json['name'] ?? '',
//       email: json['email'] ?? '',
//       phone: json['phone'] ?? '',
//       dateOfBirth: json['dateOfBirth'] ?? '',
//       address: json['address'] ?? '',
//       profileImagePath: json['profileImagePath'] ?? '',
//     );
//   }

//   // Copy with method for updates
//   Student copyWith({
//     String? id,
//     String? name,
//     String? email,
//     String? phone,
//     String? dateOfBirth,
//     String? address,
//     String? profileImagePath,
//   }) {
//     return Student(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       email: email ?? this.email,
//       phone: phone ?? this.phone,
//       dateOfBirth: dateOfBirth ?? this.dateOfBirth,
//       address: address ?? this.address,
//       profileImagePath: profileImagePath ?? this.profileImagePath,
//     );
//   }
// }
class Student {
  final String id;
  final String registerNumber;
  final String name;
  final String sex;
  final String email;
  final String phone;
  final DateTime dateOfBirth;
  final String address;
  final String state;
  final String district;
  final String profileImagePath;

  Student({
    required this.id,
    required this.registerNumber,
    required this.name,
    required this.sex,
    required this.email,
    required this.phone,
    required this.dateOfBirth,
    required this.address,
    required this.state,
    required this.district,
    this.profileImagePath = '',
  });

  // Calculate age from dateOfBirth
  int getAge() {
    final today = DateTime.now();
    int age = today.year - dateOfBirth.year;
    if (today.month < dateOfBirth.month ||
        (today.month == dateOfBirth.month && today.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'registerNumber': registerNumber,
      'name': name,
      'sex': sex,
      'email': email,
      'phone': phone,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'address': address,
      'state': state,
      'district': district,
      'profileImagePath': profileImagePath,
    };
  }

  // Convert from JSON
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'].toString(),
      registerNumber: json['registerNumber'] ?? '',
      name: json['name'] ?? '',
      sex: json['sex'] ?? 'Male',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      dateOfBirth: json['dateOfBirth'] is String
          ? DateTime.parse(json['dateOfBirth'])
          : json['dateOfBirth'] ?? DateTime.now(),
      address: json['address'] ?? '',
      state: json['state'] ?? 'Cairo',
      district: json['district'] ?? 'Nasr City',
      profileImagePath: json['profileImagePath'] ?? '',
    );
  }

  // CopyWith method
  Student copyWith({
    String? id,
    String? registerNumber,
    String? name,
    String? sex,
    String? email,
    String? phone,
    DateTime? dateOfBirth,
    String? address,
    String? state,
    String? district,
    String? profileImagePath,
  }) {
    return Student(
      id: id ?? this.id,
      registerNumber: registerNumber ?? this.registerNumber,
      name: name ?? this.name,
      sex: sex ?? this.sex,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      state: state ?? this.state,
      district: district ?? this.district,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }
}

