import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_entity.dart';

abstract class CategoriesRepo {
  Future<Either<List<CategoryEntity>, String>> getCategories();
}
