import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/services/provider_cart.dart';
import 'package:store_app/core/styles.dart';
import 'package:store_app/core/themes.dart';
import 'package:store_app/features/screens/view/cart_screen.dart';
import 'package:store_app/features/screens/view/category_Screen.dart';
import 'package:store_app/features/screens/widgets/cart/cart_image.dart';

import '../../../../core/models/products_model.dart';

class FullCartWidgets extends StatelessWidget {
  const FullCartWidgets(
      {super.key,
        required this.model,
      required this.title,
      required this.category,
      required this.price,
      required this.index,
      required this.img, required this.cartModel});

  final String title, category, img;
  final double price;
  final ProductsModel cartModel;
  final ProductsModel model;
  final int index;

  @override
  Widget build(BuildContext context) {
    var cartProvider=Provider.of<ProviderCart>(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      width: 200.w,
      height: 350.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        // color: ThemesApp.lightTheme(context).canvasColor,
        border: Border.all(color: Colors.blueAccent, width: 1.w),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CartImage(
            index: index,
            img: img,
           item:model ,
          ),
          SizedBox(
            height: 10.h,
          ),
          Text(
            title,
            style: StylesApp.fontStyle18,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
          SizedBox(
            height: 10.h,
          ),
          InkWell(
            onTap: () {
               Navigator.of(context).push(MaterialPageRoute(builder: (context) => CategoryScreen(),));
            },
            child: Container(
              height: 35.h,
              width: 160.w,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(10),
                // border: Border.all(color:ThemesApp.lightBluishColor,width: 1.w )
              ),
              child: Center(
                  child: Text(
                category,
                style: StylesApp.fontStyleLight18,
              )),
            ),
          ),
          SizedBox(
            height: 15.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${price}",
                style: StylesApp.fontStyle21,
              ),
              InkWell(
                onTap: (){
                  final ScaffoldMessengerState addToCartMsg = ScaffoldMessenger.of(context);
                  addToCartMsg.showSnackBar(
                    SnackBar(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      backgroundColor: Colors.black,
                      action: SnackBarAction(
                        label: 'Go to Cart',
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
                        },
                      ),
                      behavior: SnackBarBehavior.floating,
                      content: Text(
                        "Product added to cart",
                        style: StylesApp.fontStyle14.copyWith(color: Colors.white),
                      ),
                    ),
                  );

                  ProductsModel cartItem = ProductsModel(
                    id: cartModel.id,
                    title: cartModel.title,
                    price: cartModel.price,
                    quantity: 1,
                    totalPrice: cartModel.price,
                    img: cartModel.img,
                    desc: cartModel.desc,
                    category: cartModel.category!,
                  );

                  if (cartItem.totalPrice == null) {
                    print("Error: Total price is null for item ${cartItem.id}");
                  } else {
                    cartProvider.addItem(cartItem);
                  }

                },
                child: const Icon(
                  Icons.add_shopping_cart_rounded,
                  color: Colors.blueAccent,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
