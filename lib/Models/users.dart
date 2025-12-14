class Users {
  final id;
  final username;
  final password;
  final email;
  final city;
  final phone;
  final address;
  final Map<String, dynamic> name;
  Users({
    required this.id,
    required this.username,
    required this.password,
    required this.email,
    required this.city,
    required this.phone,
    required this.name,
    required this.address,
  });
  factory Users.fromjson(Map<String, dynamic> map) {
    return Users(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      email: map['email'],
      city: map['city'],
      phone: map['phone'],
      name: map['name'],
      address: map['address'],
    );
  }
}
