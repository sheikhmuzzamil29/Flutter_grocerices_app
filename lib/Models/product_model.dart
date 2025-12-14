class ProductModel {
  final int id;
  final String title;
  String price;
  final String desc;
  final String category;
  final String img;
  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.desc,
    required this.category,
    required this.img,
  });
  Map<String, dynamic> tojson() {
    return {
      "id": id,
      "title": title,
      "price": price,
      "description": desc,
      "category": category,
      "image": img,
    };
  }

  factory ProductModel.fromjson(Map<String, dynamic> items) {
    return ProductModel(
      id: items['id'],
      title: items['title'],
      price: items['price'].toString(),
      desc: items['description'],
      category: items['category'],
      img: items['image'],
    );
  }
}
