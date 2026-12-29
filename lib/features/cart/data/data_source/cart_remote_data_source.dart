import 'package:ecommerce_app/features/cart/data/model/CartResponse.dart';

abstract class CartRemoteDataSource {
  Future<void> addToCart({required String productId, required String token});

  Future<CartResponse> getCart({required String token});

  Future<CartResponse> updateCartProductQuantity(
      {required String token, required String productId, required String count});

  Future<CartResponse> removeProductFromCart(
      {required String token, required String productId});

  Future<CartResponse> clearCart({required String token});
}
