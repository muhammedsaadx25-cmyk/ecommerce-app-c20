
import 'package:ecommerce_app/features/cart/domain/entities/cart_item_product_entity.dart';
import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/data/model/Brand.dart';
import 'package:ecommerce_app/features/products_screen/data/model/Subcategory.dart';

class CartItemProduct {
  CartItemProduct({
      this.subcategory, 
      this.id, 
      this.title, 
      this.quantity, 
      this.imageCover, 
      this.category, 
      this.brand, 
      this.ratingsAverage, 
});

  CartItemProduct.fromJson(dynamic json) {
    if (json['subcategory'] != null) {
      subcategory = [];
      json['subcategory'].forEach((v) {
        subcategory?.add(Subcategory.fromJson(v));
      });
    }
    id = json['_id'];
    title = json['title'];
    quantity =( json['quantity'] as num?)?.toInt();
    imageCover = json['imageCover'];
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    brand = json['brand'] != null ? Brand.fromJson(json['brand']) : null;
    ratingsAverage = (json['ratingsAverage'] as num?)?.toInt();
    id = json['id'] ?? json['_id'];
  }
  List<Subcategory>? subcategory;
  String? id;
  String? title;
  int? quantity;
  String? imageCover;
  Category? category;
  Brand? brand;
  int? ratingsAverage;

CartItemProductEntity toCartItemProductEntity() => CartItemProductEntity(
      id: id, title: title, quantity: quantity, imageCover: imageCover);
  // Map<String, dynamic> toJson() {
  //   final map = <String, dynamic>{};
  //   if (subcategory != null) {
  //     map['subcategory'] = subcategory?.map((v) => v.toJson()).toList();
  //   }
  //   map['_id'] = id;
  //   map['title'] = title;
  //   map['quantity'] = quantity;
  //   map['imageCover'] = imageCover;
  //   if (category != null) {
  //     map['category'] = category?.toJson();
  //   }
  //   if (brand != null) {
  //     map['brand'] = brand?.toJson();
  //   }
  //   map['ratingsAverage'] = ratingsAverage;
  //   map['id'] = id;
  //   return map;
  // }

}