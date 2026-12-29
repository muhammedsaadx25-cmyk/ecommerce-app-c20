import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/widget/product_counter.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/color_and_size_cart_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({
    super.key,
    required this.imagePath,
    required this.title,
    this.color,
    this.colorName,
    this.size,
    required this.price,
    required this.onDeleteTap,
    required this.quantity,
    required this.onIncrementTap,
    required this.onDecrementTap,
    this.onTap,
  });

  final String imagePath;
  final String title;
  final Color? color;
  final String? colorName;
  final int? size;
  final int price;
  final void Function() onDeleteTap;
  final int quantity;
  final void Function(int value) onIncrementTap;
  final void Function(int value) onDecrementTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    bool isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final imageHeight = isPortrait ? height * 0.142 : height * 0.23;
    final imageWidth = isPortrait ? width * 0.29 : 165.w;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: isPortrait ? height * 0.14 : width * 0.23,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            color: ColorManager.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            // display image in the container
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                border: Border.all(
                  color: ColorManager.primary.withValues(alpha: 0.3),
                ),
              ),
              child: _buildProductImage(imageHeight, imageWidth),
            ),
            // display details product=========================
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p8.w,
                  vertical: AppPadding.p8.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // title and delete button ==
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getBoldStyle(
                              color: ColorManager.textColor,
                              fontSize: AppSize.s18.sp,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: onDeleteTap,
                          child: Image.asset(
                            IconsAssets.icDelete,
                            color: ColorManager.textColor,
                            height: 22.h,
                            width: 22.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // display color and size===================
                    if (color != null && colorName != null && size != null) ...[
                      ColorAndSizeCartItem(
                        color: color!,
                        colorName: colorName!,
                        size: size!,
                      ),
                      const Spacer(),
                    ],
                    // display price and quantity =================
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'EGP $price',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: getBoldStyle(
                              color: ColorManager.textColor,
                              fontSize: AppSize.s18.sp,
                            ),
                          ),
                        ),
                        ProductCounter(
                          add: onIncrementTap,
                          productCounter: quantity,
                          remove: onDecrementTap,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(double imageHeight, double imageWidth) {
    if (imagePath.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: imagePath,
        fit: BoxFit.cover,
        height: imageHeight,
        width: imageWidth,
        placeholder: (context, url) => SizedBox(
          height: imageHeight,
          width: imageWidth,
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => SizedBox(
          height: imageHeight,
          width: imageWidth,
          child: const Icon(Icons.broken_image_outlined),
        ),
      );
    }
    if (imagePath.isEmpty) {
      return SizedBox(
        height: imageHeight,
        width: imageWidth,
        child: const Icon(Icons.image_not_supported_outlined),
      );
    }
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      height: imageHeight,
      width: imageWidth,
    );
  }
}
