import 'package:SliceCut/Models/AddCart.dart';
import 'package:SliceCut/Models/product_model.dart';
import 'package:SliceCut/network/api_client.dart';
import 'package:SliceCut/pages/cart_page/cart.dart';
import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  List<Addcart> listvalues = [];
  ApiClient api;
  CartProvider({required this.api});
  Future<void> AddtoCart(
    ProductModel p,
    int user_id,
    BuildContext context,
  ) async {
    final result = await Addcart(
      id: p.id,
      title: p.title,
      description: p.desc,
      price: p.price,
      category: p.category,
      img: p.img,
    ).tojson(p.id, user_id);
    final response = await api.AddCartItem(result);
    if (response.statusCode == 201) {
      final listData = response.data;
      List product = listData['products'];
      final result_data = product
          .map((e) => Addcart.fromjson(Map<String, dynamic>.from(e)))
          .toList();
      //debugPrint(listData['products'].toString());
      //debugPrint(result_data[0].title.toString());

      listvalues.addAll(result_data);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MyCart()),
      );
    }
    notifyListeners();
  }

  List<Addcart> getCartData() {
    return listvalues;
  }

  Future<void> removeItem(BuildContext context, Addcart c) async {
    final result = await api.removeCartItem(c.id);
    if (result.statusCode == 200) {
      debugPrint("remove");
      listvalues.remove(c);
      Navigator.pop(context);
      // Navigator.pushAndRemoveUntil(
      //   context,
      //   MaterialPageRoute(builder: (context) => MyCart()),
      //   (route) => false,
      // );
      // return ScaffoldMessenger.of(
      //   context,
      // ).showSnackBar(SnackBar(content: Text("Item Deleted")));
    }
    notifyListeners();
  }
}
