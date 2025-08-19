import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/services/provider_cart.dart';
import 'package:store_app/features/screens/widgets/cart/cart_image.dart';

import '../../../core/styles.dart';

class FavoritesScreen  extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cart = Provider.of<ProviderCart>(context);
    final favorites = cart.favorites;
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text("Favorites" ,),
      ),
      body: SafeArea(
          child: favorites.isEmpty
              ? const Center(child: Text('No favorites yet!'))
              : ListView.builder(
               itemCount: favorites.length,
              itemBuilder:(context, index) {
                return Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                      margin:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        // color: ThemesApp.lightTheme(context).canvasColor,
                        border: Border.all(color: Colors.blueAccent, width: 1.w),
                      ),
                  child: Column(
                    children: [
                      CartImage(index: index, img: favorites[index].img!, item: favorites[index],),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        favorites[index].title!,
                        style: StylesApp.fontStyle18,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        height: 35.h,
                        width: 160.w,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(10),
                          // border: Border.all(color:ThemesApp.lightBluishColor,width: 1.w )
                        ),
                        child: Center(
                            child: Text(
                              favorites[index].category!,
                              style: StylesApp.fontStyleLight18,
                            )),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      Text(
                        "\$${favorites[index].price}",
                        style: StylesApp.fontStyle21,
                      )
                    ],
                  ),
                );
              },
          ),
      ),

    );
  }
}
