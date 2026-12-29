// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:ecommerce_app/core/register_modules/register_module.dart'
    as _i1027;
import 'package:ecommerce_app/features/auth/data/remote/data_source/auth_remote_data_source.dart'
    as _i35;
import 'package:ecommerce_app/features/auth/data/remote/data_source_impl/auth_api_remote_data_source.dart'
    as _i962;
import 'package:ecommerce_app/features/auth/data/repo_impl/auth_repo_impl.dart'
    as _i935;
import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart'
    as _i963;
import 'package:ecommerce_app/features/auth/domain/usecases/login_usecase.dart'
    as _i962;
import 'package:ecommerce_app/features/auth/domain/usecases/register_usecase.dart'
    as _i948;
import 'package:ecommerce_app/features/auth/presentation/sign_in/view_model/sign_in_view_model.dart'
    as _i954;
import 'package:ecommerce_app/features/auth/presentation/sign_up/view_model/signup_viewModel.dart'
    as _i571;
import 'package:ecommerce_app/features/cart/data/data_source/cart_remote_data_source.dart'
    as _i674;
import 'package:ecommerce_app/features/cart/data/data_source_impl/cart_api_remote_data_source.dart'
    as _i968;
import 'package:ecommerce_app/features/cart/data/repo_impl/cart_repo_impl.dart'
    as _i75;
import 'package:ecommerce_app/features/cart/domain/repo/cart_repo.dart'
    as _i155;
import 'package:ecommerce_app/features/cart/domain/usecases/add_to_cart_usecase.dart'
    as _i229;
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_usecase.dart'
    as _i555;
import 'package:ecommerce_app/features/cart/domain/usecases/remove_product_from_cart_usecase.dart'
    as _i621;
import 'package:ecommerce_app/features/cart/domain/usecases/update_product_quantity_usecase.dart'
    as _i807;
import 'package:ecommerce_app/features/cart/presentation/cart_cubit/cart_cubit.dart'
    as _i172;
import 'package:ecommerce_app/features/main_layout/home/data/data_source/categories_remote_data_source.dart'
    as _i180;
import 'package:ecommerce_app/features/main_layout/home/data/data_source_impl/categories_api_remote_data_source.dart'
    as _i645;
import 'package:ecommerce_app/features/main_layout/home/data/repo_impl/categories_repo_impl.dart'
    as _i184;
import 'package:ecommerce_app/features/main_layout/home/domain/repo/categories_repo.dart'
    as _i628;
import 'package:ecommerce_app/features/main_layout/home/domain/usecases/categories_usecase.dart'
    as _i56;
import 'package:ecommerce_app/features/main_layout/home/presentation/categories_cubit.dart'
    as _i243;
import 'package:ecommerce_app/features/products_screen/data/data_source/products_remote_data_source.dart'
    as _i666;
import 'package:ecommerce_app/features/products_screen/data/data_source_impl/products_api_remote_data_source.dart'
    as _i753;
import 'package:ecommerce_app/features/products_screen/data/repo_impl/products_repo_impl.dart'
    as _i1065;
import 'package:ecommerce_app/features/products_screen/domain/repo/produxcts_repo.dart'
    as _i389;
import 'package:ecommerce_app/features/products_screen/domain/usecases/products_usecase.dart'
    as _i463;
import 'package:ecommerce_app/features/products_screen/presentation/products_cubit.dart'
    as _i797;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.factory<_i361.Dio>(() => registerModule.getDio());
    gh.singleton<_i674.CartRemoteDataSource>(
        () => _i968.CartAPIRemoteDataSource(dio: gh<_i361.Dio>()));
    gh.singleton<_i180.CategoriesRemoteDataSource>(
        () => _i645.CategoriesApiRemoteDataSource(dio: gh<_i361.Dio>()));
    gh.singleton<_i666.ProductsRemoteDataSource>(
        () => _i753.ProductsApiRemoteDataSource(dio: gh<_i361.Dio>()));
    gh.factory<_i35.AuthRemoteDataSource>(
        () => _i962.AuthAPIRemoteDataSource(dio: gh<_i361.Dio>()));
    gh.singleton<_i389.ProductsRepo>(() => _i1065.ProductsRepoImpl(
        dataSource: gh<_i666.ProductsRemoteDataSource>()));
    gh.factory<_i963.AuthRepo>(() =>
        _i935.AuthRepoImpl(remoteDataSource: gh<_i35.AuthRemoteDataSource>()));
    gh.singleton<_i628.CategoriesRepo>(() => _i184.CategoriesRepoImpl(
        dataSource: gh<_i180.CategoriesRemoteDataSource>()));
    gh.singleton<_i155.CartRepo>(() =>
        _i75.CartRepoImpl(remoteDataSource: gh<_i674.CartRemoteDataSource>()));
    gh.singleton<_i463.ProductsUseCase>(
        () => _i463.ProductsUseCase(repo: gh<_i389.ProductsRepo>()));
    gh.singleton<_i56.CategoriesUseCase>(() =>
        _i56.CategoriesUseCase(categoriesRepo: gh<_i628.CategoriesRepo>()));
    gh.factory<_i962.LoginUseCase>(
        () => _i962.LoginUseCase(authRepo: gh<_i963.AuthRepo>()));
    gh.factory<_i948.RegisterUseCase>(
        () => _i948.RegisterUseCase(authRepo: gh<_i963.AuthRepo>()));
    gh.singleton<_i229.AddToCartUseCase>(
        () => _i229.AddToCartUseCase(cartRepo: gh<_i155.CartRepo>()));
    gh.singleton<_i555.GetCartUseCase>(
        () => _i555.GetCartUseCase(cartRepo: gh<_i155.CartRepo>()));
    gh.singleton<_i621.RemoveProductFromCartUseCase>(() =>
        _i621.RemoveProductFromCartUseCase(cartRepo: gh<_i155.CartRepo>()));
    gh.singleton<_i807.UpdateProductQuantityUseCase>(() =>
        _i807.UpdateProductQuantityUseCase(cartRepo: gh<_i155.CartRepo>()));
    gh.factory<_i797.ProductsCubit>(() =>
        _i797.ProductsCubit(productsUseCase: gh<_i463.ProductsUseCase>()));
    gh.factory<_i954.SignInViewModel>(
        () => _i954.SignInViewModel(loginUseCase: gh<_i962.LoginUseCase>()));
    gh.factory<_i172.CartCubit>(() => _i172.CartCubit(
          addToCartUseCase: gh<_i229.AddToCartUseCase>(),
          getCartUseCase: gh<_i555.GetCartUseCase>(),
          updateProductQuantityUseCase:
              gh<_i807.UpdateProductQuantityUseCase>(),
          removeProductFromCartUseCase:
              gh<_i621.RemoveProductFromCartUseCase>(),
        ));
    gh.factory<_i571.RegisterViewModel>(() =>
        _i571.RegisterViewModel(registerUseCase: gh<_i948.RegisterUseCase>()));
    gh.factory<_i243.CategoriesCubit>(() =>
        _i243.CategoriesCubit(categoriesUseCase: gh<_i56.CategoriesUseCase>()));
    return this;
  }
}

class _$RegisterModule extends _i1027.RegisterModule {}
