import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/core/resources/constants_manager.dart';
import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/data/data_source/products_remote_data_source.dart';
import 'package:ecommerce_app/features/products_screen/data/model/ProductsResponse.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: ProductsRemoteDataSource)
class ProductsApiRemoteDataSource implements ProductsRemoteDataSource{
  
  Dio dio;
  ProductsApiRemoteDataSource({required this.dio});
  @override
  Future<ProductsResponse> getProducts(String categoryId)async {
    try{
      var response =
          await dio.get(RemoteConstant.productsEndPoint, queryParameters: {
        "category": categoryId
      });
      return ProductsResponse.fromJson(response.data);
    }catch(exception){
      print("exception message.....\n\n");
      print(exception.toString());
      String? message;
      if(exception is DioException){
        message = exception.response?.data['message'];
      }

      throw RemoteException(message: message ?? "Failed to get products");
    }
  }
  
}