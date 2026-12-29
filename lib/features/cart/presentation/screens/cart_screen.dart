import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/utils/dialog_utils.dart';
import 'package:ecommerce_app/features/cart/presentation/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_item_widget.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/total_price_and_checkout_botton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<CartCubit>().getCart();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cart',
          style: getMediumStyle(fontSize: 20, color: ColorManager.textColor),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: ImageIcon(
              AssetImage(IconsAssets.icSearch),
              color: ColorManager.primary,
            ),
          ),
          IconButton(
            onPressed: () => context.read<CartCubit>().getCart(),
            icon: ImageIcon(
              AssetImage(IconsAssets.icCart),
              color: ColorManager.primary,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppPadding.p14),
        child: BlocConsumer<CartCubit, CartState>(
          listener: (context, state) {
            final cubit = context.read<CartCubit>();
            if (state is AddToCartSuccessState) {
              DialogUtils.showToast('Added to cart', Colors.green);
              cubit.getCart();
            } else if (state is AddToCartErrorState) {
              DialogUtils.showToast(state.message, Colors.red);
            } else if (state is UpdateProductQuantityErrorState) {
              DialogUtils.showToast(state.message, Colors.red);
            } else if (state is RemoveProductFromCartSuccessState) {
              DialogUtils.showToast('Product removed from cart', Colors.green);
            } else if (state is RemoveProductFromCartErrorState) {
              DialogUtils.showToast(state.message, Colors.red);
            } else if (state is GetCartErrorState && cubit.currentCart != null) {
              DialogUtils.showToast(state.message, Colors.red);
            }
          },
          builder: (context, state) {
            final cubit = context.read<CartCubit>();
            final cart = cubit.currentCart;

            if (state is GetCartLoadingState && cart == null) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is GetCartErrorState && cart == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: getMediumStyle(
                        color: ColorManager.textColor,
                        fontSize: AppSize.s16.sp,
                      ),
                    ),
                    SizedBox(height: AppSize.s12.h),
                    ElevatedButton(
                      onPressed: () => cubit.getCart(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            final items = cart?.cartItems ?? [];
            if (items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 64.sp,
                      color: ColorManager.primary.withValues(alpha: 0.5),
                    ),
                    SizedBox(height: AppSize.s12.h),
                    Text(
                      'Your cart is empty',
                      style: getMediumStyle(
                        color: ColorManager.textColor,
                        fontSize: AppSize.s18.sp,
                      ),
                    ),
                  ],
                ),
              );
            }

            final isUpdating = state is UpdateProductQuantityLoadingState ||
                state is RemoveProductFromCartLoadingState ||
                state is GetCartLoadingState;

            return Column(
              children: [
                if (isUpdating)
                  Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: LinearProgressIndicator(color: ColorManager.primary),
                  ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () => cubit.getCart(),
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: AppSize.s12.h),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final productId = item.cartItemProductEntity?.id ?? '';
                        final currentCount = item.count ?? 1;
                        return CartItemWidget(
                          imagePath:
                              item.cartItemProductEntity?.imageCover ?? '',
                          title: item.cartItemProductEntity?.title ?? '',
                          price: item.price ?? 0,
                          quantity: currentCount,
                          onDeleteTap: () {
                            if (productId.isNotEmpty) {
                              cubit.removeProductFromCart(productId: productId);
                            }
                          },
                          onIncrementTap: (value) {
                            if (productId.isNotEmpty) {
                              cubit.updateProductQuantity(
                                productId: productId,
                                count: value + 1,
                              );
                            }
                          },
                          onDecrementTap: (value) {
                            if (productId.isEmpty) return;
                            if (value > 1) {
                              cubit.updateProductQuantity(
                                productId: productId,
                                count: value - 1,
                              );
                            } else {
                              cubit.removeProductFromCart(productId: productId);
                            }
                          },
                        );
                      },
                    ),
                  ),
                ),
                TotalPriceAndCheckoutBotton(
                  totalPrice: cart?.totalCartPrice ?? 0,
                  checkoutButtonOnTap: () {
                    DialogUtils.showToast('Proceeding to checkout', Colors.green);
                  },
                ),
                SizedBox(height: 10.h),
              ],
            );
          },
        ),
      ),
    );
  }
}
