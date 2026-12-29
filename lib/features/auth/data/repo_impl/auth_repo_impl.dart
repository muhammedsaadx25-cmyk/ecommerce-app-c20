import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/features/auth/data/models/LoginResponse.dart';
import 'package:ecommerce_app/features/auth/data/models/RegisterResponse.dart';
import 'package:ecommerce_app/features/auth/data/models/login_request.dart';
import 'package:ecommerce_app/features/auth/data/models/register_request.dart';
import 'package:ecommerce_app/features/auth/data/remote/data_source/auth_remote_data_source.dart';
import 'package:ecommerce_app/features/auth/domain/entities/login_entity.dart';
import 'package:ecommerce_app/features/auth/domain/entities/register_entity.dart';
import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  AuthRemoteDataSource remoteDataSource;

  AuthRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<RegisterEntity, String>> register(RegisterRequest request) async {
    try {
      RegisterResponse response = await remoteDataSource.register(request);
      return left(response.user.toRegisterEntity());
    } on RemoteException catch (exception) {
      return right(exception.message);
    }
  }

  @override
  Future<Either<LoginEntity, String>> login(LoginRequest request) async {
    try {
      LoginResponse response = await remoteDataSource.login(request);
      return left(response.toLoginEntity());
    } on RemoteException catch (exception) {
      return right(exception.message);
    }
  }
}
