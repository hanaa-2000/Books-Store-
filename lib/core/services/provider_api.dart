import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:store_app/core/api/product_api.dart';
import 'package:store_app/core/models/products_model.dart';

class ProviderApi  extends ChangeNotifier{
  ProductApi pro = ProductApi();

  Future<List<ProductsModel>>getProducts()async{
    var body = await pro.getProducts();

    Iterable list = jsonDecode(body);

    return list.map((product) =>ProductsModel.fromJson(product),).toList();
  }

  List<String> _categories = [];
  List<String> get categories => _categories;

  Map<String, dynamic> _productsByCategory = {};
  Map<String, dynamic> get productsByCategory => _productsByCategory;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> fetchCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _categories = List<String>.from(await pro.fetchCategories());
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductsByCategory(String category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _productsByCategory[category] = await pro.fetchProductsByCategory(category);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }









}