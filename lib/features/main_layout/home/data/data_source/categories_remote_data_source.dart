import 'package:ecommerce_app/features/main_layout/home/data/model/CategoriesResponse.dart';

abstract class CategoriesRemoteDataSource{

  Future<CategoriesResponse>getCategories();
}