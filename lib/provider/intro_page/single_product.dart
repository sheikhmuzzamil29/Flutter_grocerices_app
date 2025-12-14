import 'package:SliceCut/Models/product_model.dart';
import 'package:SliceCut/network/api_client.dart';
import 'package:SliceCut/utils/share_perference.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SingleProduct with ChangeNotifier {
  bool isloading = false;
  int count = 1;
  double total = 0;
  SharePerference perference = SharePerference();
  ApiClient api;
  ProductModel? single_product;
  SingleProduct({required this.api});
  Future<void> getsingleproduct(int id) async {
    isloading = true;
    debugPrint(id.toString());
    //ApiClient apiClient = ApiClient(networkClient: NetworkClient());
    final result = await api.getsingleproduct(id);
    if (result.statusCode == 200) {
      Map<String, dynamic> responsebody = result.data;
      single_product = ProductModel.fromjson(responsebody);
      isloading = false;
      //single_product. = ProductModel.fromjson(responsebody) as Map?;
      // .map(
      //   (e) => ProductModel.fromjson(Map<String, dynamic>.from(e as Map)),
      // )
      // .toList();

      await perference.saveString('savePrice', single_product!.price);
      debugPrint(single_product!.title);
    }
    notifyListeners();
  }

  void addNumber(final value) async {
    final savePrice = await perference.getString('savePrice');
    count++;
    debugPrint(count.toString());
    // final value = single_product!.price;
    // debugPrint(value.toString());

    total = double.parse(savePrice) * count;
    print(total);

    single_product!.price = total.toString();

    //total += value;
    notifyListeners();
  }

  void subtractNumber() async {
    final savePrice = await perference.getString('savePrice');
    count--;
    debugPrint(count.toString());
    final total = double.parse(savePrice) * count;
    print(total);
    single_product!.price = total.toString();
    notifyListeners();
  }

  void changeprice(final value) {
    total = value * count;
    Map<String, dynamic> map = {"price": total};
    single_product = ProductModel.fromjson(map);
    notifyListeners();
  }
}
