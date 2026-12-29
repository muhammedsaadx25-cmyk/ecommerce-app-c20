import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/core/resources/constants_manager.dart';
import 'package:ecommerce_app/features/main_layout/home/data/data_source/categories_remote_data_source.dart';
import 'package:ecommerce_app/features/main_layout/home/data/model/CategoriesResponse.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: CategoriesRemoteDataSource)
class CategoriesApiRemoteDataSource implements CategoriesRemoteDataSource {
  Dio dio;

  CategoriesApiRemoteDataSource({required this.dio});

  @override
  Future<CategoriesResponse> getCategories() async {
    try{
      var response = await dio.get(RemoteConstant.categoriesEndPoint);
      return CategoriesResponse.fromJson(response.data);
    }catch(exception){
      String? message;
      if(exception is DioException){
        message = exception.response?.data["message"];
      }
      throw RemoteException(message: message ?? "Failed to get categories");
    }
  }
}
