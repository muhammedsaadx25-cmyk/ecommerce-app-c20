import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/data/model/ProductsResponse.dart';

abstract class  ProductsRemoteDataSource{
 Future<ProductsResponse> getProducts(String categoryId);
}