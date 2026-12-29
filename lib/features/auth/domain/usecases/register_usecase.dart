import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/auth/data/models/register_request.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';
import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';
@injectable
class RegisterUseCase{
  AuthRepo authRepo;
  RegisterUseCase({required this.authRepo});
  Future<Either<RegisterEntity, String>>invoke(RegisterRequest request){
    return authRepo.register(request);
  }
}