class UserModel {
  String username;
  String email;
  String passowrd;
  String firstName;
  String lastName;
  String phoneNumber;

  UserModel({
    required this.username,
    required this.email,
    required this.passowrd,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'],
      email: json['email'],
      passowrd: json['password'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      phoneNumber: json['phoneNumber'],
    );
  }
}
