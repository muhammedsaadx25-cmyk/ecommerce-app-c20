
import 'package:ecommerce_app/features/cart/domain/entities/cart_item_entity.dart';

class CartEntity{

  List<CartItemEntity>? cartItems;
  int? totalCartPrice;
  CartEntity({required this.cartItems, required this.totalCartPrice});

}