import 'package:flutter/material.dart';
import '../models/products_model.dart';
class ProviderCart  extends ChangeNotifier {

  final List<ProductsModel> _items = [];

  List<ProductsModel> get items => [..._items];
  final List<ProductsModel> _favorites = [
  ]; // This should hold the favorite items

   List<ProductsModel> get favorites => [..._favorites];
  int get countItem => _items.length;

  void addItem(ProductsModel productsModel) {
    if (productsModel.quantity == null || productsModel.totalPrice == null) {
      print("Error: Quantity or total price is null");
      return;
    }
    print("Added product: ${productsModel.title} in category: ${productsModel.category}");  // Debugging

    int index = _items.indexWhere((item) => item.id == productsModel.id);
    if (index != -1) {
      ProductsModel existingItem = _items[index];
      ProductsModel updatedItem = existingItem.copyWith(
        quantity: (existingItem.quantity ?? 0) + productsModel.quantity!,
        totalPrice: (existingItem.totalPrice ?? 0) + productsModel.totalPrice!,
      );
      _items[index] = updatedItem;
    } else {
      _items.add(productsModel);
    }
    notifyListeners();
  }

  void removeItem(double id) {
    _items.removeWhere((element) => element.id == id);
    notifyListeners();
  }

  void increaseQuantity(double id) {
    final index = _items.indexWhere((e) => e.id == id);
    if (index == -1) return;

    _items[index].quantity = (_items[index].quantity ?? 0) + 1;
    _items[index].totalPrice = _items[index].price! * _items[index].quantity!;
    notifyListeners();
  }

  getQuantity(double id) {
    final index = _items.indexWhere((e) => e.id == id);
    return index != -1 ? _items[index].quantity ?? 0 : 0;
  }

  void decreaseQuantity(double id) {
    final index = _items.indexWhere((e) => e.id == id);
    if (index == -1) return; // Check if index is valid

    if (_items[index].quantity! > 1) {
      _items[index].quantity = _items[index].quantity! - 1;
      _items[index].totalPrice = _items[index].price! * _items[index].quantity!;
    } else {
      _items.removeAt(index); // Remove item if quantity is 1
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void removeSingleItem(int id) {
    final index = _items.indexWhere((e) => e.id == id);
    if (index == -1) return; // Check if index is valid

    if (_items[index].quantity! > 1) {
      _items[index].quantity = _items[index].quantity! - 1;
      _items[index].totalPrice = _items[index].price! * _items[index].quantity!;
    } else {
      _items.removeAt(index); // Remove item if quantity is 1
    }
    notifyListeners();
  }

  int totalPrice() {
    double calculatedTotalPrice = _items.fold(
        0, (sum, item) => sum + (item.totalPrice ?? 0));

    // Optional: log only in debug mode
    assert(() {
      print('Total Price: $calculatedTotalPrice');
      return true;
    }());
    return calculatedTotalPrice.round();
  }

  void toggleFavorite(double id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].isFavorite =
      !_items[index].isFavorite; // Toggle favorite status

      if (_items[index].isFavorite) {
        _favorites.add(_items[index]); // Add to favorites
      } else {
        _favorites.removeWhere((item) =>
        item.id == id); // Remove from favorites
      }

      notifyListeners(); // Notify listeners for the change
    }
  }


  List<ProductsModel> getItemsByCategory(String category) {
    final filteredItems = _items.where((item) => item.category == "electronics").toList();
    print("Filtered Items for category 'electronics': ${filteredItems.length}");
    // Debugging: Check what’s in filteredItems
    print("Filtered Items for category '$category': ${filteredItems.length}");
    for (var item in filteredItems) {
      print(" - ${item.title} (Category: ${item.category})");
    }

    return filteredItems;
  }
  void printAllCategories() {
    print("Categories in _items:");
    for (var item in _items) {
      print(" - ${item.category}");
    }
  }
// List<ProductsModel> get favorites => _favorites;
//   List<ProductsModel> get favorites => _items.where((item) => item.isFavorite).toList();


  // late AnimationController _controller;
  //
  // AnimationProvider(TickerProvider vsync) {
  //   _controller = AnimationController(
  //     duration: const Duration(seconds: 1),
  //     vsync: vsync,
  //   )..repeat(reverse: true);
  // }
  //
  // Animation<double> get animation => _controller.drive(Tween(begin: 0.0, end: 1.0));
  //
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }
}