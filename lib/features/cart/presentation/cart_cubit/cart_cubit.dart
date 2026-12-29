import 'package:ecommerce_app/core/resources/constants_manager.dart';
import 'package:ecommerce_app/features/auth/data/local/cache_manager.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_usecase.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/remove_product_from_cart_usecase.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/update_product_quantity_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartCubit extends Cubit<CartState> {
  CartCubit({
    required this.addToCartUseCase,
    required this.getCartUseCase,
    required this.updateProductQuantityUseCase,
    required this.removeProductFromCartUseCase,
  }) : super(CartInitialState());

  final AddToCartUseCase addToCartUseCase;
  final GetCartUseCase getCartUseCase;
  final UpdateProductQuantityUseCase updateProductQuantityUseCase;
  final RemoveProductFromCartUseCase removeProductFromCartUseCase;

  CartEntity? currentCart;

  Future<String?> _resolveToken() async {
  
    RemoteConstant.token ??= await CacheManger.getToken();
    return RemoteConstant.token;
  }

  Future<void> addToCart({required String productId}) async {
    emit(AddToCartLoadingState());
    final token = await _resolveToken();
    if (token == null || token.isEmpty) {
      emit(AddToCartErrorState(message: 'Please sign in to add items to cart'));
      return;
    }

    final result = await addToCartUseCase.invoke(
      productId: productId,
      token: token,
    );
    result.fold(
      (_) => emit(AddToCartSuccessState()),
      (message) => emit(AddToCartErrorState(message: message)),
    );
  }

  Future<void> getCart() async {
    emit(GetCartLoadingState());
    final token = await _resolveToken();
    if (token == null || token.isEmpty) {
      emit(GetCartErrorState(message: 'Please sign in to view your cart'));
      return;
    }

    final result = await getCartUseCase.invoke(token: token);
    result.fold(
      (cart) {
        currentCart = cart;
        emit(GetCartSuccessState(cart: cart));
      },
      (message) => emit(GetCartErrorState(message: message)),
    );
  }

  Future<void> updateProductQuantity({
    required String productId,
    required int count,
  }) async {
    emit(UpdateProductQuantityLoadingState());
    final token = await _resolveToken();
    if (token == null || token.isEmpty) {
      emit(UpdateProductQuantityErrorState(
        message: 'Please sign in to update product quantity',
      ));
      return;
    }

    final result = await updateProductQuantityUseCase.invoke(
      productId: productId,
      token: token,
      count: count.toString(),
    );
    result.fold(
      (cart) {
        currentCart = cart;
        emit(UpdateProductQuantitySuccessState(cart: cart));
      },
      (message) => emit(UpdateProductQuantityErrorState(message: message)),
    );
  }

  Future<void> removeProductFromCart({required String productId}) async {
    emit(RemoveProductFromCartLoadingState());
    final token = await _resolveToken();
    if (token == null || token.isEmpty) {
      emit(RemoveProductFromCartErrorState(
        message: 'Please sign in to remove items from cart',
      ));
      return;
    }

    final result = await removeProductFromCartUseCase.invoke(
      token: token,
      productId: productId,
    );
    result.fold(
      (cart) {
        currentCart = cart;
        emit(RemoveProductFromCartSuccessState(cart: cart));
      },
      (message) => emit(RemoveProductFromCartErrorState(message: message)),
    );
  }
}

sealed class CartState {}

class CartInitialState extends CartState {}

class AddToCartLoadingState extends CartState {}

class AddToCartSuccessState extends CartState {}

class AddToCartErrorState extends CartState {
  final String message;
  AddToCartErrorState({required this.message});
}

class GetCartLoadingState extends CartState {}

class GetCartSuccessState extends CartState {
  final CartEntity cart;
  GetCartSuccessState({required this.cart});
}

class GetCartErrorState extends CartState {
  final String message;
  GetCartErrorState({required this.message});
}

class UpdateProductQuantityLoadingState extends CartState {}

class UpdateProductQuantitySuccessState extends CartState {
  final CartEntity cart;
  UpdateProductQuantitySuccessState({required this.cart});
}

class UpdateProductQuantityErrorState extends CartState {
  final String message;
  UpdateProductQuantityErrorState({required this.message});
}

class RemoveProductFromCartLoadingState extends CartState {}

class RemoveProductFromCartSuccessState extends CartState {
  final CartEntity cart;
  RemoveProductFromCartSuccessState({required this.cart});
}

class RemoveProductFromCartErrorState extends CartState {
  final String message;
  RemoveProductFromCartErrorState({required this.message});
}
