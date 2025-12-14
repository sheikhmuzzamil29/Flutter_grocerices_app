class Addcart {
  final id;
  final title;
  final price;
  final description;
  final category;
  final img;
  Addcart({
    this.id,
    this.title,
    this.description,
    this.price,
    this.category,
    this.img,
  });
  Map<String, dynamic> tojson(int pid, int userid) {
    return {
      "userId": userid,
      "id": pid,
      "products": <Map>[
        {
          "id": id,
          "title": title,
          "description": description,
          "price": price,
          "category": category,
          "image": img,
        },
      ],
    };
  }

  factory Addcart.fromjson(Map<String, dynamic> map) {
    return Addcart(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      price: map['price'],
      category: map['category'],
      img: map['image'],
    );
  }
}
