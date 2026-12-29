import 'package:ecommerce_app/features/main_layout/home/data/model/category.dart';
import 'package:ecommerce_app/features/products_screen/domain/entities/product_entity.dart';
import 'package:ecommerce_app/features/products_screen/domain/usecases/products_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit({required this.productsUseCase}) : super(ProductsInitial());

  ProductsUseCase productsUseCase;

  void getProducts(String categoryId) async {
    emit(ProductsLoading());
    var result = await productsUseCase.invoke(categoryId);
    result.fold((products){
      emit(ProductsSuccess(products: products));
    }, (message){
      emit(ProductsError(message: message));
    });

  }
}

sealed class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  List<ProductEntity> products;

  ProductsSuccess({required this.products});
}

class ProductsError extends ProductsState {
  String message;

  ProductsError({required this.message});
}
