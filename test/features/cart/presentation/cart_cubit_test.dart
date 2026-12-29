import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/resources/constants_manager.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item_entity.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item_product_entity.dart';
import 'package:ecommerce_app/features/cart/domain/repo/cart_repo.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_usecase.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/remove_product_from_cart_usecase.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/update_product_quantity_usecase.dart';
import 'package:ecommerce_app/features/cart/presentation/cart_cubit/cart_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeCartRepo implements CartRepo {
  Either<void, String> addToCartResult = left(null);
  Either<CartEntity, String> getCartResult = left(
    CartEntity(cartItems: [], totalCartPrice: 0),
  );
  Either<CartEntity, String> updateQuantityResult = left(
    CartEntity(cartItems: [], totalCartPrice: 0),
  );
  Either<CartEntity, String> removeProductResult = left(
    CartEntity(cartItems: [], totalCartPrice: 0),
  );

  String? lastProductId;
  String? lastCount;
  String? lastToken;

  @override
  Future<Either<void, String>> addToCart({
    required String productId,
    required String token,
  }) async {
    lastProductId = productId;
    lastToken = token;
    return addToCartResult;
  }

  @override
  Future<Either<CartEntity, String>> getCart({required String token}) async {
    lastToken = token;
    return getCartResult;
  }

  @override
  Future<Either<CartEntity, String>> updateCartProductQuantity({
    required String token,
    required String productId,
    required String count,
  }) async {
    lastToken = token;
    lastProductId = productId;
    lastCount = count;
    return updateQuantityResult;
  }

  @override
  Future<Either<CartEntity, String>> removeProductFromCart({
    required String token,
    required String productId,
  }) async {
    lastToken = token;
    lastProductId = productId;
    return removeProductResult;
  }

  @override
  Future<Either<CartEntity, String>> clearCart({required String token}) async {
    return left(CartEntity(cartItems: [], totalCartPrice: 0));
  }
}

void main() {
  late FakeCartRepo fakeRepo;
  late CartCubit cubit;

  final sampleCart = CartEntity(
    totalCartPrice: 500,
    cartItems: [
      CartItemEntity(
        id: 'item-1',
        count: 2,
        price: 250,
        cartItemProductEntity: CartItemProductEntity(
          title: 'Running Shoes',
          quantity: 10,
          imageCover: '',
        ),
      ),
    ],
  );

  setUp(() {
    RemoteConstant.token = 'test-token';
    fakeRepo = FakeCartRepo();
    cubit = CartCubit(
      addToCartUseCase: AddToCartUseCase(cartRepo: fakeRepo),
      getCartUseCase: GetCartUseCase(cartRepo: fakeRepo),
      updateProductQuantityUseCase:
          UpdateProductQuantityUseCase(cartRepo: fakeRepo),
      removeProductFromCartUseCase:
          RemoveProductFromCartUseCase(cartRepo: fakeRepo),
    );
  });

  tearDown(() async {
    await cubit.close();
  });

  group('CartCubit', () {
    test('addToCart emits loading then success on Left', () async {
      final states = <CartState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.addToCart(productId: 'prod-1');
      await Future<void>.delayed(Duration.zero);

      expect(fakeRepo.lastProductId, 'prod-1');
      expect(fakeRepo.lastToken, 'test-token');
      expect(states[0], isA<AddToCartLoadingState>());
      expect(states[1], isA<AddToCartSuccessState>());
      await sub.cancel();
    });

    test('addToCart emits loading then error on Right', () async {
      fakeRepo.addToCartResult = right('Failed to add');
      final states = <CartState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.addToCart(productId: 'prod-1');
      await Future<void>.delayed(Duration.zero);

      expect(states[0], isA<AddToCartLoadingState>());
      expect(states[1], isA<AddToCartErrorState>());
      expect((states[1] as AddToCartErrorState).message, 'Failed to add');
      await sub.cancel();
    });

    test('getCart emits loading then success and stores currentCart', () async {
      fakeRepo.getCartResult = left(sampleCart);
      final states = <CartState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.getCart();
      await Future<void>.delayed(Duration.zero);

      expect(states[0], isA<GetCartLoadingState>());
      expect(states[1], isA<GetCartSuccessState>());
      expect((states[1] as GetCartSuccessState).cart.totalCartPrice, 500);
      expect(cubit.currentCart, sampleCart);
      await sub.cancel();
    });

    test('getCart emits loading then error on failure', () async {
      fakeRepo.getCartResult = right('Failed to get cart');
      final states = <CartState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.getCart();
      await Future<void>.delayed(Duration.zero);

      expect(states[0], isA<GetCartLoadingState>());
      expect(states[1], isA<GetCartErrorState>());
      expect((states[1] as GetCartErrorState).message, 'Failed to get cart');
      await sub.cancel();
    });

    test('updateProductQuantity emits loading then success and updates currentCart',
        () async {
      final updatedCart = CartEntity(
        totalCartPrice: 750,
        cartItems: [
          CartItemEntity(
            id: 'item-1',
            count: 3,
            price: 250,
            cartItemProductEntity: CartItemProductEntity(
              title: 'Running Shoes',
              quantity: 10,
              imageCover: '',
            ),
          ),
        ],
      );
      fakeRepo.updateQuantityResult = left(updatedCart);
      final states = <CartState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.updateProductQuantity(productId: 'item-1', count: 3);
      await Future<void>.delayed(Duration.zero);

      expect(fakeRepo.lastProductId, 'item-1');
      expect(fakeRepo.lastCount, '3');
      expect(states[0], isA<UpdateProductQuantityLoadingState>());
      expect(states[1], isA<UpdateProductQuantitySuccessState>());
      expect(cubit.currentCart?.totalCartPrice, 750);
      await sub.cancel();
    });

    test('removeProductFromCart emits loading then success and updates currentCart',
        () async {
      final emptyCart = CartEntity(totalCartPrice: 0, cartItems: []);
      fakeRepo.removeProductResult = left(emptyCart);
      final states = <CartState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.removeProductFromCart(productId: 'item-1');
      await Future<void>.delayed(Duration.zero);

      expect(fakeRepo.lastProductId, 'item-1');
      expect(states[0], isA<RemoveProductFromCartLoadingState>());
      expect(states[1], isA<RemoveProductFromCartSuccessState>());
      expect(cubit.currentCart?.cartItems, isEmpty);
      await sub.cancel();
    });
  });
}
