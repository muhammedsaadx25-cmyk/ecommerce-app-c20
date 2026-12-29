import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_entity.dart';

abstract class CartRepo{

  Future<Either<void,String>> addToCart({required String productId, required String token});

  Future<Either<CartEntity, String>> getCart({required String token});

  Future<Either<CartEntity, String>>  updateCartProductQuantity(
      {required String token, required String productId, required String count});

  Future<Either<CartEntity, String>> removeProductFromCart(
      {required String token, required String productId});

  Future<Either<CartEntity, String>> clearCart({required String token});
}