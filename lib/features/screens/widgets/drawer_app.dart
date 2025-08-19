import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/models/products_model.dart';
import 'package:store_app/core/services/provider_themes.dart';
import 'package:store_app/core/styles.dart';
import 'package:store_app/features/screens/view/cart_screen.dart';
import 'package:store_app/features/screens/view/favorites_screen.dart';
import 'package:store_app/features/screens/view/home_screen.dart';

import '../view/category_Screen.dart';

class DrawerApp extends StatelessWidget {
  const DrawerApp({super.key, });
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 50.h,
              ),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white70,
                    radius: 35.r,
                    backgroundImage:
                        const AssetImage("assets/images/landing.jpg"),
                  ),
                  SizedBox(
                    width: 8.w,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Super Store",
                          style: StylesApp.fontStyle22,
                        ),
                        Text(
                          "super_store20@gmail.com",
                          style: StylesApp.fontStyle14,
                          overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 50.h,
              ),
              buildListTile(title: "Home", icon: Icons.home,onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => HomeScreen(),));
              } ),
              buildListTile(title: "Cart", icon: Icons.shopping_cart_rounded,onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => CartScreen(),));
              }),
              buildListTile(title: "Favorite", icon: Icons.favorite,onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => FavoritesScreen(),));
              }),
              buildListTile(title: "Category", icon: Icons.category_outlined,onTap: (){
                Navigator.of(context).push(_createRoute());
              }),
              buildListTile(title: "Dark", icon: Icons.dark_mode,onTap: (){
               // Provider.of<ProviderAppTheme>(context,listen: false).toggleThemeMode(true);
              }),
              buildListTile(title: "Contact", icon: Icons.contact_page),
              buildListTile(
                  title: "About Us", icon: Icons.contact_support_rounded),
              //const Spacer(),
              SizedBox(
                height: 60.h,
              ),
              Image.asset(
                "assets/images/splash.jpg",
                width: 350.w,
              ),
              Text(
                "Flutter E-commerce App",
                style: StylesApp.fontStyleLight18,
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
        ),
      ),
    );
  }
  Route _createRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>  CategoryScreen(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.fastEaseInToSlowEaseOut;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    );
  }
  buildListTile({title, required IconData icon,void Function()? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon),
      title: Text(
        title,
        style: StylesApp.fontStyle18,
      ),
    );
  }
}
