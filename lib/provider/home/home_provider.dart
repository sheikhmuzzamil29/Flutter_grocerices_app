import 'package:SliceCut/Models/product_model.dart';
import 'package:SliceCut/network/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class HomeProvider with ChangeNotifier {
  bool isloading = false;
  ApiClient api;
  int productlength = 0;
  List<ProductModel>? product_Title;
  List<Map> category_item = [];
  List<Map> women_category_item = [];
  List<Map> electronics_category_item = [];
  List<Map> jewelery_category_item = [];
  HomeProvider({required this.api}) {
    // productlist = [];
    debugPrint("network called:$api");
    //Getproducts();
  }
  void Getproducts() async {
    isloading = true;
    Response result = await api.getproduct();

    if (result.statusCode == 200) {
      List<dynamic> responsebody = result.data as List;
      List<ProductModel> productlist = responsebody
          .map(
            (e) => ProductModel.fromjson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
      productlength = productlist.length;
      product_Title = productlist;
      isloading = false;

      for (int i = 0; i < product_Title!.length; i++) {
        if (product_Title![i].category == "men's clothing") {
          category_item.add({
            'man_cloth_id': product_Title![i].id,
            'man_cloth_title': product_Title![i].title,
            'man_cloth_desc': product_Title![i].desc,
            'man_cloth_price': product_Title![i].price,
            'man_cloth_category': product_Title![i].category,
            'man_cloth_img': product_Title![i].img,
          });
        }
        if (product_Title![i].category == "women's clothing") {
          women_category_item.add({
            'women_cloth_id': product_Title![i].id,
            'women_cloth_title': product_Title![i].title,
            'women_cloth_desc': product_Title![i].desc,
            'women_cloth_price': product_Title![i].price,
            'women_cloth_category': product_Title![i].category,
            'women_cloth_img': product_Title![i].img,
          });
        }
        if (product_Title![i].category == "electronics") {
          electronics_category_item.add({
            'electronics_id': product_Title![i].id,
            'electronics_title': product_Title![i].title,
            'electronics_desc': product_Title![i].desc,
            'electronics_price': product_Title![i].price,
            'electronics_category': product_Title![i].category,
            'electronics_img': product_Title![i].img,
          });
        }
        if (product_Title![i].category == "jewelery") {
          jewelery_category_item.add({
            'jewelery_id': product_Title![i].id,
            'jewelery_title': product_Title![i].title,
            'jewelery_desc': product_Title![i].desc,
            'jewelery_price': product_Title![i].price,
            'jewelery_category': product_Title![i].category,
            'jewelery_img': product_Title![i].img,
          });
        }
      }
    }

    debugPrint(category_item.toString());
    //debugPrint(productlength.toString());
    // debugPrint(productlist!.first.title);
    notifyListeners();
  }
}
