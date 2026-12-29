import 'package:ecommerce_app/core/di/di.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/utils/dialog_utils.dart';
import 'package:ecommerce_app/features/cart/presentation/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/features/products_screen/presentation/products_cubit.dart';
import 'package:ecommerce_app/features/products_screen/presentation/widgets/custom_product_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widget/home_screen_app_bar.dart';

class ProductsScreen extends StatelessWidget {
   ProductsScreen({super.key, required this.categoryId});
   String categoryId;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return BlocProvider(
      create: (context)=> getIt.get<ProductsCubit>()..getProducts(categoryId),
      child: Scaffold(

        appBar: const HomeScreenAppBar(
          automaticallyImplyLeading: true,
        ),
        body: BlocListener<CartCubit, CartState>(
          listener: (context, state) {
            if (state is AddToCartSuccessState) {
              DialogUtils.showToast('Added to cart successfully', Colors.green);
            } else if (state is AddToCartErrorState) {
              DialogUtils.showToast(state.message, Colors.red);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.p16),
            child: BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state){
              if(state is ProductsLoading){
                return Center(child: CircularProgressIndicator(),);
              }else if(state is ProductsError){
                return Center(child: Text(state.message ,style:  TextStyle(color: Colors.black),),);
              }else if(state is ProductsSuccess){
                return Column(
                children: [
                  Expanded(
                    child: GridView.builder(
                      itemCount: state.products.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 2,
                        childAspectRatio: 7 / 12,
                      ),
                      itemBuilder: (context, index) {
                        return CustomProductWidget(
                         product: state.products[index],
                          height: height,
                          width: width,

                        );
                      },
                      scrollDirection: Axis.vertical,
                    ),
                  )
                ],
                );
              }else{
                return SizedBox();
              }
            },

          ),
          ),
        ),
      ),
    );
  }
}
