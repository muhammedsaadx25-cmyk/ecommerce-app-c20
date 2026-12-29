import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/usecases/categories_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class CategoriesCubit extends Cubit<CategoriesState>{
  CategoriesCubit({required this.categoriesUseCase}):super(CategoriesInitial());
  CategoriesUseCase categoriesUseCase;
  void getCategories()async{
    emit(CategoriesLoading());
   var result = await  categoriesUseCase.invoke();
   result.fold((categories){
     emit(CategoriesSuccess(categories: categories));
   }, (message){
     emit(CategoriesError(message: message));
   });
  }
}


sealed class CategoriesState{}
class CategoriesInitial extends CategoriesState{}
class CategoriesLoading extends CategoriesState{}
class CategoriesSuccess extends CategoriesState{
  List<CategoryEntity> categories;
  CategoriesSuccess({required this.categories});
}
class CategoriesError extends CategoriesState{
  String message;
  CategoriesError({required this.message});
}
