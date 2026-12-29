import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/auth/data/models/LoginResponse.dart';
import 'package:ecommerce_app/features/auth/data/models/RegisterResponse.dart';
import 'package:ecommerce_app/features/auth/data/models/login_request.dart';
import 'package:ecommerce_app/features/auth/data/models/register_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/login_entity.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';

abstract class AuthRepo{
  Future<Either<RegisterEntity, String>>register(RegisterRequest request);
  Future<Either<LoginEntity, String>>login(LoginRequest request);
}