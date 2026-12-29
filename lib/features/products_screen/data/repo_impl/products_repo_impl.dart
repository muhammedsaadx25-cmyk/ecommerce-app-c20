import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/custom_exceptions/app_exception.dart';
import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/data/data_source/products_remote_data_source.dart';
import 'package:ecommerce_app/features/products_screen/domain/entities/product_entity.dart';
import 'package:ecommerce_app/features/products_screen/domain/repo/produxcts_repo.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: ProductsRepo)
class ProductsRepoImpl implements ProductsRepo{

 ProductsRemoteDataSource dataSource;
 ProductsRepoImpl({required this.dataSource});
  @override
  Future<Either<List<ProductEntity>, String>> getProducts(String categoryId) async{
    try{
      var response = await dataSource.getProducts(categoryId);
      return left(response.products!
          .map((product) => product.toProductEntity())
          .toList());
    }on RemoteException catch(exception){
      return right(exception.message);
    }
  }

}