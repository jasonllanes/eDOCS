class AuthToken {
  final String token;

  AuthToken({required this.token});

  factory AuthToken.fromJson(Map<String, dynamic> json) {
    return AuthToken(token: json['auth_token']);
  }

  Map<String, dynamic> toJson() {
    return {'auth_token': token};
  }
}
