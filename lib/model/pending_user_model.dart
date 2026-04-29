class PendingUser {
  final int id;
  final String firstName;
  final String lastName;
  final String birthDate;
  final String? profileImage;
  final String? idImage; 

  PendingUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    this.profileImage,
    this.idImage,
  });

  factory PendingUser.fromJson(Map<String, dynamic> json) {
    return PendingUser(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      birthDate: json['birth_date'],
      profileImage: json['profile_image'],
      idImage: json['id_image'],
    );
  }
}
