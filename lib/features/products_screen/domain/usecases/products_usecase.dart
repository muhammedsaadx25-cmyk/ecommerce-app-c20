import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/domain/entities/product_entity.dart';
import 'package:ecommerce_app/features/products_screen/domain/repo/produxcts_repo.dart';
import 'package:injectable/injectable.dart';
@singleton
class ProductsUseCase{
  ProductsRepo repo;

  ProductsUseCase({required this.repo});
  Future<Either<List<ProductEntity>, String>> invoke(String categoryId){
    return repo.getProducts(categoryId);
  }
}