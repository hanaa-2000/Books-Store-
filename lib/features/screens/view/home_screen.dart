import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/models/products_model.dart';
import 'package:store_app/core/services/provider_cart.dart';
import 'package:store_app/features/screens/widgets/cart/list_cart.dart';
import '../../../core/services/provider_api.dart';
import '../widgets/build_app_bar.dart';
import '../widgets/drawer_app.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var pro = Provider.of<ProviderApi>(context).getProducts();
    final Random random = Random();
    return Scaffold(
      drawer:  DrawerApp(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
          child: Column(
            children: [
              const BuildAppBar(),
              Expanded(
                child: Consumer<ProviderApi>(
                  builder: (context, value, child) {
                    return FutureBuilder<List<ProductsModel>>(
                      future: pro,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          print("RRRRRRRRRRRR :: ${snapshot.error}");
                          return const Center(
                            child: Text("OOPS!!! This No Data Found"),
                          );
                        } else if (snapshot.hasData) {

                          var data = snapshot.data;

                          return  ListCart(products: data!,);

                        } else {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: Colors.blue,
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
