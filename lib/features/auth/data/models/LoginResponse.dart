import 'User.dart';

class LoginResponse {
  LoginResponse({
      required this.message,
      required this.user,
      required this.token,});

  LoginResponse.fromJson(dynamic json): this(message: json["message"],token: json["token"], user: User.fromJson(json["user"]));
  String message;
  User user;
  String token;


}