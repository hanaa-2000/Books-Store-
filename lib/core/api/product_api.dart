
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:store_app/core/consts.dart';


class ProductApi{


  Future getProducts()async{

    var res =await http.get(Uri.parse(ConstsApp.apiKey));

    var body = res.body;

    if(res.statusCode == 200){
      return body;
    }
    else{
      throw Exception ("Error:::${res.statusCode}");
    }


  }
  Future<List<dynamic>> fetchCategories() async {
    const String url = 'https://fakestoreapi.com/products/categories';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception("Failed to load categories");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
  Future fetchProductsByCategory(String category) async {
    String url = 'https://fakestoreapi.com/products/category/$category';
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }














}