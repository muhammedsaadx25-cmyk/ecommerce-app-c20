import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/resources/assets_manager.dart';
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
import 'package:ecommerce_app/features/cart/presentation/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestCartRepo implements CartRepo {
  CartEntity cart = CartEntity(
    totalCartPrice: 500,
    cartItems: [
      CartItemEntity(
        id: 'cart-item-1',
        count: 2,
        price: 250,
        cartItemProductEntity: CartItemProductEntity(
          id: 'product-1',
          title: 'Nike Air Jordan',
          quantity: 10,
          imageCover: '',
        ),
      ),
    ],
  );

  String? lastUpdatedProductId;
  String? lastUpdatedCount;
  String? lastRemovedProductId;

  @override
  Future<Either<void, String>> addToCart({
    required String productId,
    required String token,
  }) async {
    return left(null);
  }

  @override
  Future<Either<CartEntity, String>> getCart({required String token}) async {
    return left(cart);
  }

  @override
  Future<Either<CartEntity, String>> updateCartProductQuantity({
    required String token,
    required String productId,
    required String count,
  }) async {
    lastUpdatedProductId = productId;
    lastUpdatedCount = count;
    final parsedCount = int.parse(count);
    cart = CartEntity(
      totalCartPrice: parsedCount * 250,
      cartItems: [
        CartItemEntity(
          id: 'cart-item-1',
          count: parsedCount,
          price: 250,
          cartItemProductEntity: CartItemProductEntity(
            id: productId,
            title: 'Nike Air Jordan',
            quantity: 10,
            imageCover: '',
          ),
        ),
      ],
    );
    return left(cart);
  }

  @override
  Future<Either<CartEntity, String>> removeProductFromCart({
    required String token,
    required String productId,
  }) async {
    lastRemovedProductId = productId;
    cart = CartEntity(totalCartPrice: 0, cartItems: []);
    return left(cart);
  }

  @override
  Future<Either<CartEntity, String>> clearCart({required String token}) async {
    cart = CartEntity(totalCartPrice: 0, cartItems: []);
    return left(cart);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel toastChannel =
      MethodChannel('PonnamKarthik/fluttertoast');

  setUp(() {
    RemoteConstant.token = 'test-token';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toastChannel, (call) async => true);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toastChannel, null);
  });

  Widget createTestWidget(CartCubit cubit) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      builder: (context, child) => BlocProvider.value(
        value: cubit,
        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(0.6),
            ),
            child: child!,
          ),
          home: const CartScreen(),
        ),
      ),
    );
  }

  testWidgets(
    'CartScreen loads cart, increments/decrements quantity, and removes item',
    (tester) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repo = _TestCartRepo();
      final cubit = CartCubit(
        addToCartUseCase: AddToCartUseCase(cartRepo: repo),
        getCartUseCase: GetCartUseCase(cartRepo: repo),
        updateProductQuantityUseCase:
            UpdateProductQuantityUseCase(cartRepo: repo),
        removeProductFromCartUseCase:
            RemoveProductFromCartUseCase(cartRepo: repo),
      );

      await tester.pumpWidget(createTestWidget(cubit));
      await tester.pumpAndSettle();

      // Verify initial cart item and total price
      expect(find.text('Nike Air Jordan'), findsOneWidget);
      expect(find.text('EGP 250'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('EGP 500'), findsOneWidget);

      // Increment quantity
      await tester.tap(find.byIcon(Icons.add_circle_outline));
      await tester.pumpAndSettle();

      expect(repo.lastUpdatedProductId, 'product-1');
      expect(repo.lastUpdatedCount, '3');
      expect(find.text('3'), findsOneWidget);
      expect(find.text('EGP 750'), findsOneWidget);

      // Decrement quantity
      await tester.tap(find.byIcon(Icons.remove_circle_outline));
      await tester.pumpAndSettle();

      expect(repo.lastUpdatedProductId, 'product-1');
      expect(repo.lastUpdatedCount, '2');
      expect(find.text('2'), findsOneWidget);
      expect(find.text('EGP 500'), findsOneWidget);

      // Remove item using delete icon
      await tester.tap(
        find.byWidgetPredicate(
          (w) =>
              w is Image &&
              w.image is AssetImage &&
              (w.image as AssetImage).assetName == IconsAssets.icDelete,
        ),
      );
      await tester.pumpAndSettle();

      expect(repo.lastRemovedProductId, 'product-1');
      expect(find.text('Your cart is empty'), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      await cubit.close();
    },
  );
}
