import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_entity.dart';

class Category {
  Category({
      this.id, 
      this.name, 
      this.slug, 
      this.image, 
      this.createdAt, 
      this.updatedAt,});

  Category.fromJson(dynamic json) {
    id = json['_id'];
    name = json['name'];
    slug = json['slug'];
    image = json['image'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
  String? id;
  String? name;
  String? slug;
  String? image;
  String? createdAt;
  String? updatedAt;
CategoryEntity toCategoryEntity()=> CategoryEntity(name: name!, image: image!, id: id!);


}