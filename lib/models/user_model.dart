class UserModel {
  final String email;
  final String username;
  final String firstName;
  final String lastName;
  final String age;
  final String phone;
  final String address;

  const UserModel({
    required this.email,
    required this.username,
    this.firstName = '',
    this.lastName = '',
    this.age = '',
    this.phone = '',
    this.address = '',
  });
}
