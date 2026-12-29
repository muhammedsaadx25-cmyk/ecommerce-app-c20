import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/core/resources/constants_manager.dart';
import 'package:ecommerce_app/features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:ecommerce_app/features/cart/data/model/CartResponse.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: CartRemoteDataSource)
class CartAPIRemoteDataSource implements CartRemoteDataSource {


  Dio dio;

  CartAPIRemoteDataSource({required this.dio});

  @override
  Future<void> addToCart(
      {required String productId, required String token}) async {
    try {
      var response = await dio.post(RemoteConstant.cartEndPoint,
          data: {"productId": productId},
          options: Options(headers: {"token": token}));

    } catch (exception) {


      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? "Failed to add");
    }
  }

  @override
  Future<CartResponse> getCart({required String token}) async {
    try {
      var response = await dio.get(RemoteConstant.cartEndPoint,
          options: Options(headers: {"token": token}));
      return CartResponse.fromJson(response.data);
    } catch (exception) {
      print("Exception message....\n\n");
      print(exception.toString());
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? "Failed to get cart");
    }
  }


  @override
  Future<CartResponse> updateCartProductQuantity(
      {required String token, required String productId, required String count}) async {
   try {
      var response = await dio.put(
        "${RemoteConstant.cartEndPoint}/$productId",
        data: {"count": count},
        options: Options(headers: {
          "token": token,
        }),
      );
      return CartResponse.fromJson(response.data);
    }catch (exception) {
     String? message;
     if (exception is DioException) {
       message = exception.response?.data['message'];
     }
     throw RemoteException(message: message ?? "Failed to update product quantity");
   }
  }



  @override
  Future<CartResponse> removeProductFromCart(
      {required String token, required String productId}) async{
    try {
      var response = await dio.delete("${RemoteConstant.cartEndPoint}/$productId", options: Options(headers: {"token":token}));
      return CartResponse.fromJson(response.data);
    }catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? "Failed to remove product");
    }

  }

  @override
  Future<CartResponse> clearCart({required String token}) async{
    try {
      var response = await dio.delete(RemoteConstant.cartEndPoint, options: Options(headers: {"token":token}));
      return CartResponse.fromJson(response.data);
    }catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? "Failed to clear cart");
    }
  }




}