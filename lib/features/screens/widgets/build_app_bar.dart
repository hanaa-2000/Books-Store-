import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/themes.dart';

import '../../../core/services/provider_cart.dart';
import '../view/cart_screen.dart';

class BuildAppBar extends StatefulWidget {
  const BuildAppBar({super.key});

  @override
  State<BuildAppBar> createState() => _BuildAppBarState();
}

class _BuildAppBarState extends State<BuildAppBar> {


  @override
  Widget build(BuildContext context) {
    var cart = Provider.of<ProviderCart>(context);
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.white,
      title: Image.asset(
        "assets/images/splash.jpg",
        width: 350.w,
      ),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => CartScreen(),));
          },
          icon: Stack(
            children: [
              Icon(
                Icons.shopping_cart,
                size: 30,
                color: ThemesApp.lightTheme(context).colorScheme.onSecondary,
              ),
              Positioned(
                  top: 0.h,
                  right: 0.w,
                  child: InkWell(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => CartScreen(),));
                    },
                    child: Container(
                        width: 15.w,
                        height: 15.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black,
                        ),
                        child: Center(
                            child: Text(
                          "${cart.items.length}" ,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400),
                        ))),
                  )),
            ],
          ),
        )
      ],
    );

    // Container(
    //   padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
    //   child: Row(
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //     children: [
    //       InkWell(
    //         onTap: () {
    //           Navigator.push(
    //               context,
    //               MaterialPageRoute(
    //                 builder: (context) => DrawerApp(),
    //               ));
    //         },
    //         child: Icon(Icons.menu,
    //             size: 30.r,
    //             color: ThemesApp.lightTheme(context).colorScheme.onSecondary),
    //       ),
    //       Image.asset(
    //         "assets/images/splash.jpg",
    //         width: 280.w,
    //       ),
    //
    //       // Row(
    //       //   children: [
    //       //     Text("SUPER ",style: StylesApp.fontStyle241,),
    //       //     Text("STORE",style: StylesApp.fontStyle242,),
    //       //   ],
    //       // ),
    //
    //       Icon(
    //         Icons.shopping_cart,
    //         color: ThemesApp.lightTheme(context).colorScheme.onSecondary,
    //       )
    //     ],
    //   ),
    // );
  }
}
