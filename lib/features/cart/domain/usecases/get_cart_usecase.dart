import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/repo/cart_repo.dart';
import 'package:injectable/injectable.dart';
@singleton
class GetCartUseCase{
  CartRepo cartRepo;
  GetCartUseCase({required this.cartRepo});
  Future<Either<CartEntity, String>>invoke({required String token}){
    return cartRepo.getCart(token: token);
  }
}