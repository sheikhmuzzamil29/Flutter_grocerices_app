class Token {
  final token_value;
  Token({required this.token_value});
  factory Token.fromjson(Map<String, dynamic> map) {
    return Token(token_value: map['token']);
  }
}
