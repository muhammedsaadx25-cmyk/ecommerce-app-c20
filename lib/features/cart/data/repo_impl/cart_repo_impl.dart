import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/repo/cart_repo.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: CartRepo)
class CartRepoImpl implements CartRepo{
  CartRemoteDataSource remoteDataSource;
  CartRepoImpl({required this.remoteDataSource});
  @override
  Future<Either<void, String>> addToCart({required String productId, required String token}) async{
    try{
      var response =
          await remoteDataSource.addToCart(productId: productId, token: token);
      return left(null);
    }on RemoteException catch(exception){
      return right(exception.message);
    }
  }


  @override
  Future<Either<CartEntity, String>> getCart({required String token})async {
    try{
      var response =
          await remoteDataSource.getCart(token: token);
      return left(response.cart!.toCartEntity());
    }on RemoteException catch(exception){
      return right(exception.message);
    }
  }


  @override
  Future<Either<CartEntity, String>> updateCartProductQuantity({required String token, required String productId, required String count})async {
    try{
      var response =
      await remoteDataSource.updateCartProductQuantity(token: token, productId: productId, count: count);
      return left(response.cart!.toCartEntity());
    }on RemoteException catch(exception){
      return right(exception.message);
    }
  }

  @override
  Future<Either<CartEntity, String>> removeProductFromCart({required String token, required String productId})async {
    try{
      var response =
      await remoteDataSource.removeProductFromCart(token: token, productId: productId);
      return left(response.cart!.toCartEntity());
    }on RemoteException catch(exception){
      return right(exception.message);
    }

  }


  @override
  Future<Either<CartEntity, String>> clearCart({required String token}) async{
    try{
      var response =
          await remoteDataSource.clearCart(token: token,);
      return left(response.cart!.toCartEntity());
    }on RemoteException catch(exception){
      return right(exception.message);
    }
  }



}