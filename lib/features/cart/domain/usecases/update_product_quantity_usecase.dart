import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/repo/cart_repo.dart';
import 'package:injectable/injectable.dart';
@singleton
class UpdateProductQuantityUseCase{
  CartRepo cartRepo;
  UpdateProductQuantityUseCase({required this.cartRepo});

  Future<Either<CartEntity, String>> invoke({required String productId, required String token, required String count}){
    return cartRepo.updateCartProductQuantity(productId: productId, token: token, count:count );
  }
}