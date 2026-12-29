import 'package:ecommerce_app/features/auth/domain/entities/login_entity.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';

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


  LoginEntity toLoginEntity()=>LoginEntity(token:token);

}