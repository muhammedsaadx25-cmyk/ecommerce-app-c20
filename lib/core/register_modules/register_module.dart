import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RegisterModule {
  Dio getDio() {
    Dio dio = Dio(
      BaseOptions(baseUrl: "https://ecommerce.routemisr.com/api/v1/")

    );
    return dio;
  }
}