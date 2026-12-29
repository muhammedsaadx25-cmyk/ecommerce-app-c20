import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/cart/domain/repo/cart_repo.dart';
import 'package:injectable/injectable.dart';
@singleton
class AddToCartUseCase{
  CartRepo cartRepo;
  AddToCartUseCase({required this.cartRepo});

  Future<Either<void, String>> invoke({required String productId, required String token}){
    return cartRepo.addToCart(productId: productId, token: token);
  }
}