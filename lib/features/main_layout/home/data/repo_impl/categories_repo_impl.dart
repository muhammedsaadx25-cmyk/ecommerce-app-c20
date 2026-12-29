import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/features/main_layout/home/data/data_source/categories_remote_data_source.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/repo/categories_repo.dart';
import 'package:injectable/injectable.dart';
@Singleton(as:CategoriesRepo )
class CategoriesRepoImpl implements CategoriesRepo {
  CategoriesRemoteDataSource dataSource;

  CategoriesRepoImpl({required this.dataSource});

  @override
  Future<Either<List<CategoryEntity>, String>> getCategories() async {
    try {
      var response = await dataSource.getCategories();
      return left(response.categories!
          .map((category) => category.toCategoryEntity())
          .toList());
    } on RemoteException catch (exception) {
      return right(exception.message);
    }
  }
}
