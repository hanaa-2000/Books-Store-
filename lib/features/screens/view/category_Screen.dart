import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/models/products_model.dart';
import 'package:store_app/core/services/provider_api.dart';
import 'package:store_app/core/services/provider_cart.dart';

class CategoryScreen extends StatefulWidget
{

  CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
List<Widget> icon=[
  Icon(Icons.watch_outlined,color: Colors.white,),
  Icon(Icons.shopping_bag_outlined,color: Colors.white,),
  Image.asset("assets/images/tshirt.png",width: 25,color: Colors.white,) ,
  Icon(Icons.diamond,color: Colors.white,),

];
String selected = "electronics";

  @override
  Widget build(BuildContext context) {
    final category = Provider.of<ProviderApi>(context,);


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Category",
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20,),
              SizedBox(
                height: 80,
                child: FutureBuilder(
                    future: category.fetchCategories(),
                    builder: (context, snapshot) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: category.categories.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selected =category.categories[index];
                              });
                            },
                            child: Container(
                              width: 180,
                              height: 80,
                              padding: const EdgeInsets.all(10),
                              margin: const EdgeInsets.only(left: 10,right: 10),
                              decoration: BoxDecoration(
                                color:Colors.blue[300] ,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child:  Column(
                                children: [
                                  icon[index],
                                  const SizedBox(height: 5,),
                                  Text(category.categories[index],style: const TextStyle(color: Colors.white,fontSize: 18),),

                                ],
                              ),
                            ),
                          );
                        },);
                    },
                ),
              ),
              SizedBox(height: 20,),
              SizedBox(
                width: 390,
                child:            
                FutureBuilder(
                     future: category.fetchProductsByCategory(selected) ,
                      builder: (context, snapshot) {
                       if(snapshot.connectionState == ConnectionState.waiting){
                         return const Center(child: CircularProgressIndicator());
                       }
                       else if(snapshot.hasError ){
          
                          return Center(
                              child: Column(
                            children: [
                              Text("datasssssssssss"),
                              Text('Error: ${snapshot.error}'),
                            ],
                          ));
                        }else{
                         final products = category.productsByCategory[selected] ?? [];
          
          
                         return  ListView.builder(
                           itemCount: products.length,
                           shrinkWrap: true,
                           itemBuilder: (context, index) {
                             final product = products[index];
                             return Container(
                            margin: EdgeInsets.all(4),
                               padding: EdgeInsets.all(20),
                               decoration: BoxDecoration(
                                 //color: Colors.blue,
                                 border: Border.all(color: Colors.black),
                                 borderRadius: BorderRadius.circular(20)
                               ),
                               child: ListTile(
                                 style: ListTileStyle.list,
                                 splashColor: Colors.black,
                                 leading:Image.network(product['image'],
                                   height: 150.h,
                                   width: 120.w,
                                   fit: BoxFit.contain,
                                   colorBlendMode: BlendMode.overlay,),
                                 title: Text(product['title'], style: TextStyle(color: Colors.black,),overflow: TextOverflow.ellipsis,),
                                subtitle: Text("Price: ${product['price']}"),
                                 // trailing: IconButton(
                                 //   icon: Icon(
                                 //     product.isFavorite ? Icons.favorite : Icons.favorite_border,
                                 //     color: product.isFavorite ? Colors.red : Colors.grey,
                                 //   ),
                                 //   onPressed: () {
                                 //     // providerCart.toggleFavorite(product.id!);
                                 //   },
                                 // ),
                               ),
                             );
                           },
                         );
                       }
          
                      },
          
                    ),
              ),
              SizedBox(height: 50,),
          
          
          
            ],
          ),
        ),
      ),
    );
  }
}

// class ContinuousAnimatedText extends StatefulWidget {
//   @override
//   _ContinuousAnimatedTextState createState() => _ContinuousAnimatedTextState();
// }
//
// class _ContinuousAnimatedTextState extends State<ContinuousAnimatedText>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 1),
//       vsync: this,
//     )..repeat(reverse: true); // Repeat the animation
//
//     _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         FadeTransition(
//           opacity: _animation,
//           child: Text(
//             'Welcome to Page Two!',
//             style: TextStyle(fontSize: 24),
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
// }
