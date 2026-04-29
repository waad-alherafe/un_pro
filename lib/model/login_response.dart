import 'package:un_project/model/user_model.dart';

class LoginResponse {
  final String message;
  final String accessToken;
  final String tokenType;

  LoginResponse({
    required this.message,
    required this.accessToken,
    required this.tokenType,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json['message'],
      accessToken: json['access_token'],
      tokenType: json['token_type'],
    );
  }
}
