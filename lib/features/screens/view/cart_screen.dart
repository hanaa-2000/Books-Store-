import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/colors_app.dart';
import 'package:store_app/features/screens/widgets/build_app_bar.dart';

import '../../../core/services/provider_cart.dart';
import '../widgets/cart/cart_item_widget.dart';

class CartScreen  extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cart = Provider.of<ProviderCart>(context);
    return Scaffold(
      body: SafeArea(
        child:Column(
          children: [
            BuildAppBar(),
            SizedBox(height: 30.h,),
            
            Expanded(
              child: ListView.builder(
                itemCount: cart.items.length,
                  physics: const BouncingScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder:(context , index){
                    return CartItemWidget(items: cart.items[index],);
                  } ),
            ),
            

          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: 10.h),
        margin: EdgeInsets.symmetric(horizontal: 10.w,vertical: 10.h),
        height: 45.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.black,
        ),
        child: Center(child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("\$ ${cart.totalPrice()}\t\t",style:const TextStyle(fontSize: 21,color:Colors.white,fontWeight: FontWeight.w600)),
            const Text("Pay Now",style:TextStyle(fontSize: 18,color:Colors.white70,)),
          ],
        )),
      ),
    );
  }
}
