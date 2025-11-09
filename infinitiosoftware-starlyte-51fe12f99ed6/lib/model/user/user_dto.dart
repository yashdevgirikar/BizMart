

class UserDto {
  final String? userId;
  final String? userName;
  final String? password;
  final String? email;
  final Set<String>? roles; // mapping UserRole enum -> Set<String>
  final String? mobileNumber;
  final String? firstName;
  final String? lastName;
  final DateTime? dob;
  final String? gender;

  UserDto({
    this.userId,
    this.userName,
    this.password,
    this.email,
    this.roles,
    this.mobileNumber,
    this.firstName,
    this.lastName,
    this.dob,
    this.gender,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      password: json['password'] as String?,
      email: json['email'] as String?,
      roles: (json['roles'] as List<dynamic>?)?.map((e) => e.toString()).toSet(),
      mobileNumber: json['mobileNumber'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      dob: json['dob'] != null ? DateTime.tryParse(json['dob']) : null,
      gender: json['gender'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'password': password,
      'email': email,
      'roles': roles?.toList(),
      'mobileNumber': mobileNumber,
      'firstName': firstName,
      'lastName': lastName,
      'dob': dob?.toIso8601String(),
      'gender': gender,
    };
  }
}
