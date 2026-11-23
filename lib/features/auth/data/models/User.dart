import 'package:ecommerce_app/features/auth/domain/entities/user_entity.dart';

class User {
  User({
      required this.name,
      required this.email,
      required this.role,});

 User.fromJson(dynamic json) : this(name:json['name'], email: json['email'] , role: json['role']);

  String name;
  String email;
  String role;

UserEntity toUserEntity(){
  return UserEntity(name: name, email: email, role: role);
}

}