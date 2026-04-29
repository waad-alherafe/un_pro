class ApprovedUser {
  final int id;
  final String firstName;
  final String lastName;
  final String phone;
  final String birthDate;
  final String role;
  final String? profileImage;

  ApprovedUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.birthDate,
    required this.role,
    this.profileImage,
  });

  factory ApprovedUser.fromJson(Map<String, dynamic> json) {
    return ApprovedUser(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phone: json['phone'],
      birthDate: json['birth_date'],
      role: json['role'],
      profileImage: json['profile_image'],
    );
  }
}
