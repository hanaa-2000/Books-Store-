class CartModel{

  int? id;
  int? quantity;
  double? totalPrice;
  String? title;
  double? price;
  String? category;
  String? image;

  CartModel({this.id, this.quantity, this.totalPrice, this.title, this.price,
      this.category, this.image});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: int.parse(json["id"]),
      quantity: int.parse(json["quantity"]),
      totalPrice: double.parse(json["totalPrice"]),
      title: json["title"],
      price: double.parse(json["price"]),
      category: json["category"],
      image: json["image"],
    );
  }
//
  CartModel copyWith({
    int? id,
    int? quantity,
    double? totalPrice,
    String? title,
    double? price,
    String? category,
    String? image,
  }) {
    return CartModel(
      id: id ?? this.id,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      title: title ?? this.title,
      price: price ?? this.price,
      category: category ?? this.category,
      image: image ?? this.image,
    );
  }

}