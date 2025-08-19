import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/services/provider_cart.dart';
import 'package:store_app/core/themes.dart';

import '../../../../core/models/products_model.dart';


class CartImage extends StatefulWidget {
  const CartImage({super.key, required this.index, required this.img, required this.item});

  final int index;
  final String img;
  final ProductsModel item;

  @override
  State<CartImage> createState() => _CartImageState();
}

class _CartImageState extends State<CartImage> {
  bool isFav=true;
  @override
  Widget build(BuildContext context) {
    var cart = Provider.of<ProviderCart>(context);
    return Container(
      child: Stack(
        children: [
          // Container(
          //   width: 150.w,
          //   height: 150.h,
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(20.r),
          //     color: ColorsApp.categoryColor[index],
          //   ),
          //
          // ),
          InkWell(
            onTap: () {
             openImage(context , widget.img);
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.network(
                widget.img,
                height: 150.h,
                width: double.infinity,
                fit: BoxFit.contain,
                colorBlendMode: BlendMode.overlay,
              ),
            ),
          ),
          Positioned(
            right: 2.w,
            top: 2.h,
            child: CircleAvatar(
              backgroundColor:
                  ThemesApp.lightTheme(context).canvasColor,
              child:  InkWell(
                onTap:() {
                  setState(() {
                    isFav=!isFav;
                  });
                  cart.toggleFavorite(widget.item.id!);
                } ,
                child: Icon(
                  cart.favorites.contains(widget.item)&& isFav ?Icons.favorite:Icons.favorite_outline_rounded,
                  color:  cart.favorites.contains(widget.item)?Colors.red:Colors.red,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  openImage(BuildContext context ,img){

    return showDialog(
      context: context,
      useSafeArea: true,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          actionsPadding: EdgeInsets.zero,
          buttonPadding: EdgeInsets.zero,
          contentPadding:  EdgeInsets.all(8.r),
          iconPadding: EdgeInsets.zero,
          elevation: 0,

          title: SizedBox(
            //width: 400.w,
            child: Row(
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.close)),
              ],
            ),
          ),
          content: InteractiveViewer(
            minScale: .1.sp,
            maxScale: 1.9.sp,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Image.network(img,
                  fit: BoxFit.contain,)),
          ),
        );
      }
      );
    }
}
