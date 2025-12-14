class AuthRequest {
  final username;
  final password;
  AuthRequest({this.username, this.password});
  Map<String, dynamic> tojson() {
    return {'username': username, "password": password};
  }

  factory AuthRequest.fromjson(Map<String, dynamic> map) {
    return AuthRequest(username: map['username'], password: map['password']);
  }
}
