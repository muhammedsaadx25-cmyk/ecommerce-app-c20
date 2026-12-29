import 'package:ecommerce_app/features/cart/domain/entities/cart_item_product_entity.dart';
import 'package:ecommerce_app/features/products_screen/domain/entities/product_entity.dart';

class CartItemEntity{
  int? count;
  String? id;
  CartItemProductEntity? cartItemProductEntity;
  int? price;
  CartItemEntity({required this.id, required this.count, required this.price, required this.cartItemProductEntity});
}
