import 'package:SliceCut/Models/product_model.dart';
import 'package:SliceCut/network/api_client.dart';
import 'package:flutter/material.dart';

class FavouriteProvider with ChangeNotifier {
  List<ProductModel> list_product = [];

  final icon = Icons.favorite_border;
  ApiClient api;
  FavouriteProvider({required this.api});
  bool iconChange = false;
  Future<void> favouriteChange(int id) async {
    final response = await api.getsingleproduct(id);
    if (response.statusCode == 200) {
      Map<String, dynamic> product = response.data;
      debugPrint(product.toString());
      final product_items = ProductModel.fromjson(product);
      list_product.add(product_items);
    }
    iconChange = true;
    notifyListeners();
  }

  List<ProductModel> getlistFavourite() {
    return list_product;
  }
}
