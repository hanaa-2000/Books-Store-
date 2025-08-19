import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app/features/screens/widgets/cart/full_cart_widgets.dart';
import '../../../../core/models/products_model.dart';

class ListCart extends StatelessWidget {
  ListCart({
    super.key,
    required this.products,
  });

  final List<ProductsModel> products;
  final Random random = Random();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 2/4
          //mainAxisExtent: 350.h,
      ),
      itemCount: products.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return FullCartWidgets(
          model: products[index],
          img: products[index].img!,
          index: random.nextInt(7),
          title: products[index].title!,
          category: products[index].category!,
          price: products[index].price!,
          cartModel: products[index],
        );
      },
    );
  }
}
