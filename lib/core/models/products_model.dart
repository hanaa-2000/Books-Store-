
class ProductsModel{

  double ? id;
  String ? title;
  String ? desc;
  String ?img;
  String ? category;
  double? price;
  double? quantity;
  double? totalPrice;
  bool isFavorite;
  ProductsModel({this.isFavorite=false,required this.totalPrice,required this.quantity,
      required this.id,required this.title,required this.desc,required this.img,required this.category,required this.price});


  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      id: (json["id"] is int) ? json["id"].toDouble() : double.tryParse(json["id"].toString()),
      title: json["title"],
      desc: json["description"],
      img: json["image"],
      category: json["category"],
      price: (json["price"] is int) ? json["price"].toDouble() : double.tryParse(json["price"].toString()),
      totalPrice: (json["totalPrice"] is int) ? json["totalPrice"].toDouble() : double.tryParse(json["totalPrice"].toString()),
      quantity: (json["quantity"] is int) ? json["quantity"].toDouble() : double.tryParse(json["quantity"].toString()),
    );
  }
  ProductsModel copyWith({
    double? id,
    double? quantity,
    double? totalPrice,
    String? title,
    String ? desc,
    double? price,
    String? category,
    String? image,
    bool ?isFavorite,
  }) {
    return ProductsModel(
      desc: desc??this.desc,
      id: id ?? this.id,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      title: title ?? this.title,
      price: price ?? this.price,
      category: category ?? this.category,
      img: image ?? this.img,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
//   Map<String, dynamic> toJson() {
//     return {
//       "id": this.id,
//       "title": this.title,
//       "description": this.desc,
//       "image": this.img,
//       "category": this.category,
//       "price": this.price,
//     };
//   }
// //







}