import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/domain/entities/product_entity.dart';

abstract class ProductsRepo{
  Future<Either<List<ProductEntity>,String>>getProducts(String categoryId);
}