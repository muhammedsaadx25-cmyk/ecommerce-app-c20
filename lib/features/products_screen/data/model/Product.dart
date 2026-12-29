import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/domain/entities/product_entity.dart';

import 'Subcategory.dart';

import 'Brand.dart';

class Product {
  Product({
      this.sold, 
      this.images, 
      this.subcategory, 
      this.ratingsQuantity, 
      this.id, 
      this.title, 
      this.slug, 
      this.description, 
      this.quantity, 
      this.price, 
      this.imageCover, 
      this.category, 
      this.brand, 
      this.ratingsAverage, 
      this.createdAt, 
      this.updatedAt,
    this.priceAfterDiscount
});

  Product.fromJson(dynamic json) {
    sold = (json['sold'] as num).toInt();
    images = json['images'] != null ? json['images'].cast<String>() : [];
    if (json['subcategory'] != null) {
      subcategory = [];
      json['subcategory'].forEach((v) {
        subcategory?.add(Subcategory.fromJson(v));
      });
    }
    ratingsQuantity = json['ratingsQuantity'];
    title = json['title'];
    slug = json['slug'];
    description = json['description'];
    quantity = json['quantity'];
    price = (json['price'] as num).toInt();
    priceAfterDiscount = (json['priceAfterDiscount'] as num?)?.toInt();
    imageCover = json['imageCover'];
    category = json['category'] != null ? Category.fromJson(json['category']) : null;
    brand = json['brand'] != null ? Brand.fromJson(json['brand']) : null;
    ratingsAverage = (json['ratingsAverage'] as num).toDouble();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    id = json['id'];
  }
  int? sold;
  List<String>? images;
  List<Subcategory>? subcategory;
  int? ratingsQuantity;
  String? id;
  String? title;
  String? slug;
  String? description;
  int? quantity;
  int? price;
  int? priceAfterDiscount;
  String? imageCover;
  Category? category;
  Brand? brand;
  double? ratingsAverage;
  String? createdAt;
  String? updatedAt;

ProductEntity toProductEntity(){
  return ProductEntity(sold: sold, images: images, ratingsQuantity: ratingsQuantity, id: id, title: title, slug: slug, description: description, quantity: quantity, price: price, imageCover: imageCover, ratingsAverage: ratingsAverage, priceAfterDiscount: priceAfterDiscount);
}


}