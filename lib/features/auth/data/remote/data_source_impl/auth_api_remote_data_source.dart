import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/core/resources/constants_manager.dart';
import 'package:ecommerce_app/features/auth/data/models/LoginResponse.dart';
import 'package:ecommerce_app/features/auth/data/models/RegisterResponse.dart';
import 'package:ecommerce_app/features/auth/data/models/login_request.dart';
import 'package:ecommerce_app/features/auth/data/models/register_request.dart';
import 'package:ecommerce_app/features/auth/data/remote/data_source/auth_remote_data_source.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: AuthRemoteDataSource)
class AuthAPIRemoteDataSource implements AuthRemoteDataSource {
   Dio dio;

   AuthAPIRemoteDataSource({required this.dio});


  @override
  Future<RegisterResponse> register(RegisterRequest request) async {
    try {
      Response response =
          await dio.post(RemoteConstant.signUpEndPoint, data: request.toJson());

      return RegisterResponse.fromJson(response.data);
    } catch (exception) {
      print(exception.toString());
      String? message;
      if (exception is DioException) {
        message = exception.response?.data["message"];
      }
      throw RemoteException(message: message ?? "Failed to register");
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
   try {
      Response response =
          await dio.post(RemoteConstant.signInEndPoint, data: request.toJson());
      return LoginResponse.fromJson(response.data);
    }catch(exception){
     String? message;
     if(exception is DioException){
       message = exception.response?.data['message'];
     }

     throw RemoteException(message: message?? "Failed to login");
   }
  }
}
