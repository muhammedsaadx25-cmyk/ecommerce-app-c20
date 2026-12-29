


import 'package:ecommerce_app/features/cart/data/model/cart_item_product.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item_entity.dart';

class CartItem {
  CartItem({
      this.count, 
      this.id, 
      this.cartItemProduct,
      this.price,});

  CartItem.fromJson(dynamic json) {
    count = json['count'];
    id = json['_id'];
    cartItemProduct = json['product'] != null ? CartItemProduct.fromJson(json['product']) : null;
    price = (json['price'] as num?)?.toInt();
  }
  int? count;
  String? id;
  CartItemProduct? cartItemProduct;
  int? price;
CartItemEntity toCartItemEntity() => CartItemEntity(id: id, count: count, price: price, cartItemProductEntity: cartItemProduct?.toCartItemProductEntity());
  // Map<String, dynamic> toJson() {
  //   final map = <String, dynamic>{};
  //   map['count'] = count;
  //   map['_id'] = id;
  //   if (product != null) {
  //     map['product'] = product?.toJson();
  //   }
  //   map['price'] = price;
  //   return map;
  // }

}