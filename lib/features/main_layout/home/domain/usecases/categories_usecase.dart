import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/repo/categories_repo.dart';
import 'package:injectable/injectable.dart';
@singleton
class CategoriesUseCase{
  CategoriesRepo categoriesRepo;
  CategoriesUseCase({required this.categoriesRepo});
  Future<Either<List<CategoryEntity>, String>>invoke(){
   return categoriesRepo.getCategories();
  }
}