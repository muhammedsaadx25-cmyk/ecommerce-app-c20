import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/auth/data/models/login_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/user_entity.dart';
import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart';

class LoginUseCase{

  AuthRepo authRepo;
  LoginUseCase({required this.authRepo});


  Future<Either<UserEntity, String>> invoke(LoginRequest request){
    return authRepo.login(request);
  }
}