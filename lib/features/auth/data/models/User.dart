import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';
import 'package:flutter/services.dart';

class User {
  User({
      required this.name,
      required this.email,
      required this.role,});

 User.fromJson(dynamic json) : this(name:json['name'], email: json['email'] , role: json['role']);

  String name;
  String email;
  String role;

RegisterEntity toRegisterEntity() => RegisterEntity(name: name, email: email, role: role);

}