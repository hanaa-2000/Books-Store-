import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/services/provider_cart.dart';
import '../../../../core/models/products_model.dart';
import '../../../../core/styles.dart';

class CartItemWidget  extends StatelessWidget {
   const CartItemWidget({super.key, required this.items});
final ProductsModel items ;
  @override
  Widget build(BuildContext context) {
    var cart = Provider.of<ProviderCart>(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w,vertical: 4.h),
      margin: EdgeInsets.symmetric(vertical: 6.h,horizontal: 4.w),
      width: double.infinity,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        border: Border.all(color: Colors.blueAccent,),
        borderRadius: BorderRadius.circular(5.r)
      ),
      child: Row(
       crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(items.img!,width: 120.w,height: 120.h,fit: BoxFit.contain,),
          SizedBox(width: 10.w,),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 5.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text(
                items.title!,
                style: StylesApp.fontStyle18,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              SizedBox(
                height: 8.h,
              ),
              Container(
                height: 30.h,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                  // border: Border.all(color:ThemesApp.lightBluishColor,width: 1.w )
                ),
                child: Center(
                    child: Text(
                      items.category!,
                      style: StylesApp.fontStyleLight18,
                    )),
              ),
              SizedBox(
                height: 10.h,
              ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed:() {
                              cart.decreaseQuantity(items.id!);
                            },
                              icon: const Icon(Icons.remove_circle_outline)),
                          Text("${cart.getQuantity(items.id!).toInt()}",style: StylesApp.fontStyle18,),
                           IconButton(
                               onPressed: () {
              
                                 cart.increaseQuantity(items.id!);
              
                               },
                               icon: const Icon(Icons.add_circle_outline)),
                        ],
                      ),
              
                      Expanded(
                        child: Text("\$ ${items.totalPrice!.toInt()}",style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color:Colors.blue,
                        ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
              
              
                    ],
                  ),
                   ],
              ),
            ),
          ),
          IconButton(
            onPressed: (){
              cart.removeItem(items.id!);
            },
              icon: const Icon(CupertinoIcons.clear_circled_solid,)),



        ],
      ),
    );
  }
}
