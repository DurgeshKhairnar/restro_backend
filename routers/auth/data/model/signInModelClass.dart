class User {
  final String id;
  final String userName;

  const User({required this.id, required this.userName});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] as String,
      userName: json['userName'] as String,
    );
  }
}

class SignInModel {
  final String message;
  final User user;
  final String accessToken;
  final String refreshToken;

  const SignInModel({
    required this.message,
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory SignInModel.fromJson(Map<String, dynamic> json) {
    return SignInModel(
      message: json['message'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }
}