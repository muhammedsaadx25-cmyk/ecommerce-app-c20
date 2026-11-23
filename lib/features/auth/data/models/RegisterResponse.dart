import 'User.dart';

class RegisterResponse {
  RegisterResponse({
      required this.message,
      required this.user,
      required this.token,});

  RegisterResponse.fromJson(dynamic json): this(message: json["message"],token: json["token"], user: User.fromJson(json["user"]));
  String message;
  User user;
  String token;


}