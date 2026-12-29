import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/auth/data/models/login_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/login_entity.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';
import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';
@injectable
class LoginUseCase{

  AuthRepo authRepo;
  LoginUseCase({required this.authRepo});


  Future<Either<LoginEntity, String>> invoke(LoginRequest request){
    return authRepo.login(request);
  }
}